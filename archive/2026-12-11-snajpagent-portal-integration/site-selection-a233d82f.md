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

## Site selection for runtime 049bfefb

SSH verified `049bfefbbc4abf62b513a311db39b625610dd7fb`, tree `98883938b28bf99be72d3d789f3a51c5c4ffe411`, on `refs/heads/2026-12-11-snajpagent-portal-integration-managed` at `git@github.com:aither64/dev-workspace.git`. Both consumers select NAR `sha256-uPda/7bS/Un36c38Y4aY0mJFk32WR1lK6LD5jrDdV9E=`. The fetched defaults and old published leases were rechecked over SSH after both comparisons were captured. Both dated feature checkouts are clean on `2026-12-11-snajpagent-portal-integration`. The stage island is clean and detached. Publication belongs to the lead. [Joined runtime series and verification](portal-source.md#trial-refresh-on-c16cc4a8) · [Final SSH proof](/tmp/s5-site-049bfefb.hTAxnUwZ/runtime-final-ssh.log)

| Worktree under `worktrees/2026-12-11-snajpagent-portal-integration/` | Fetched default | Published lease | New head | New tree |
|---|---|---|---|---|
| `workspace` | `3865abbeca85b094c2702750b442d4ea5f7a5387` | `3339066cdcba99b357b5f7a00d34a25cd2a78df0` | `f580927a8858406e337ee61181b149540020454f` | `3877b4a5047bba8239cfe4740b41afc3a8c314ab` |
| `vpsfree-cz-configuration` | `71c8a24f1373e1792a78066b6bedff065cbfd07d` | `b181e5a0b98fa99c1cf42049c042163635b4e87b` | `f5c3282996c392724a4f5e0237dbd56f359c0ce1` | `421f8cce02bfffd49b67684a4c5f3b311c12a46e` |
| `vpsfree-cz-configuration-aitherdev-trial` | `f5c3282996c392724a4f5e0237dbd56f359c0ce1` | Private stages retained | Detached at disabled base | `421f8cce02bfffd49b67684a4c5f3b311c12a46e` |

Under `refs/recovery/2026-12-11-snajpagent-portal-integration/`, the old feature tips are saved as `{workspace,configuration}-before-049bfefb-{local,published}`. The two new tips are saved as `{workspace,configuration}-049bfefb-publication-source`. The private disabled base and ten children are saved as `aitherdev-2026-12-15-049bfefb-<stage>`. All earlier recovery refs and registered outputs were preserved. [Captured comparisons and refs](/tmp/s5-site-049bfefb.hTAxnUwZ/park.log) · [Exact private stage map](/tmp/s5-site-049bfefb.hTAxnUwZ/stage-heads.tsv)

### Complete refresh series

- Workspace `cbdb24d4a025fbcc34f63b8c94f3350865715727` updates the nested URL and runs `nix flake update vpsfree-dev-workspace/dev-workspace` with the retained qualified native override. `f580927a8858406e337ee61181b149540020454f` replays the deployment checker and tests byte-for-byte.
- Configuration `497cdb0a3b9bb73046b939d679b8979da0409587` replays the reviewed runtime paths and operator guide. `32cce1adc1aab5100972a4aa62928390de369605` is the single generated `confctl inputs channel set --commit dev-workspace devWorkspace 049bfefbbc4abf62b513a311db39b625610dd7fb` commit. The generated lock and commit message were preserved verbatim. `f5c3282996c392724a4f5e0237dbd56f359c0ce1` replays the disabled declaration and navigation.
- Each of the ten private stages replays its exact single-file diff to `cluster/cz.vpsfree/machines/aitherdev/dev-workspace-site.nix` and inherits the final lock. The published branch scopes preserve the new defaults and tracking content. The site refresh adds no migrations or public prose. The existing native migration 0010 and shared submission migrations retain their prior lineage. The runtime keeps the exact `c16cc4a8` saved-scope unit and ordinary Archive recovery section, with the published assembly's reviewed managed behavior. The package recipe installs the reader with the existing user-systemd templates. [Range diffs and reconstructed trees](/tmp/s5-site-049bfefb.hTAxnUwZ/) · [Ordinary recovery source](/tmp/s5-site-049bfefb.hTAxnUwZ/049bfefb-ordinary-recovery.md) · [Runtime provenance](portal-source.md#trial-refresh-on-c16cc4a8)

### Checks and remaining gates

Semantic graphs preserve unrelated defaults, follows targets and node sharing. The runtime node is the only semantic change from the previous feature tips. The retained inputs are shared `2281f315`, extension `eabf68d8`, app native `a78fe113`, host stock native `a7c2d628`, Home Manager `3be7d9ff`, Pi 1.5.2 and Team schema 6 with digest `150d39be29740ba97d00cb69f043705f38d8c54f518a20098c3f856cb1536d4a`. Both consumers select the exact previously attested Codex 0.177.3 derivation `6xl72hnfwrjs0q8gpsilqxd94i2rb4vh-codex-0.177.3.drv` and output `0riicvdnsyiz9rv24ghncql5h37m2x7p-codex-0.177.3`. [Graph, navigation and deployment contract](/tmp/s5-site-049bfefb.hTAxnUwZ/quick.log)

| Evaluated selection | Derivation | Expected output under `/nix/store` |
|---|---|---|
| Workspace `#default` | `g2pqxjy8azwngmzchbr5wkpzbyrqs9xg-dev-workspace-0.2.0.drv` | `b211y28550gqd3wbysb2z873s0ybrjyg-dev-workspace-0.2.0` |
| Disabled Aitherdev | `i16p0fvjx41f79z8fcchc27rc3a79snc-nixos-system-aitherdev-26.11.20261211.66c57d8.drv` | `i6hny24zm6d9hz3n4iwqx6lf1042n8xf-nixos-system-aitherdev-26.11.20261211.66c57d8` |
| Rollback helper | Existing helper | `5pzrqssyskbbi66kv3zfc1f52pqwcif5-auto-rollback.rb` |

Both heads passed complete-range reconstruction, Nix parsing, the deployment checker and six related Ruby cases with 25 assertions. The checker passed on all eleven exact stage pairs. The stage projection reproduced the prior declaration bytes, UID, helper, sudo, systemd and GRUB settings, including absence of the managed declaration, helper and unit in the disabled selection. The app evaluation reused the retained Pi context with builds and substitution disabled. The recorded paths are evaluation results. [Workspace evaluation](/tmp/s5-site-049bfefb.hTAxnUwZ/workspace-package.json) · [Disabled evaluation](/tmp/s5-site-049bfefb.hTAxnUwZ/configuration-target.json) · [Stage evaluation](/tmp/s5-site-049bfefb.hTAxnUwZ/stage-verification.log)

The full Confctl development shell had been evicted. The exact locked Confctl source `a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17` ran with the retained ABI-compatible gem bundle with matching `Gemfile.lock` and `gemset.nix`. The first guide commit stopped before writing a commit because Nixfmt was missing. Restoring exact Nixfmt 1.5.0 from the trusted cache let the ordinary Overcommit hooks pass with the pinned Ruby 3.4.13 and frozen hook bundle. The generated commit message and the replayed fallback-write message retain width advisories. Restore the full pinned shell before the authorized generation build window. [Generator and hook receipts](/tmp/s5-site-049bfefb.hTAxnUwZ/configuration-prepare.log) · [Stage hook receipts](/tmp/s5-site-049bfefb.hTAxnUwZ/stage-replay.log)

The current ordinary user profile remains `377` on `c16cc4a8`, policy 5 without an activation-lock FD. The running system and booted selection still match the December 14 readiness observation, including the absence of the managed host deployment. The accepted first-use eligibility still applies through that observation. Refresh registration and state evidence during the approved cut. Final artifacts and rooted generations, the selected profile and saved-scope proof, explicit deployment approval and the actual boot-safe writer fence remain gates. [Cutover checklist](rollout.md#december-15-decision-and-first-use-evidence)

## Site selection for runtime f3bf9d97

Both candidate site locks select published runtime `f3bf9d973d943263aa4bb81f8f8eaadf254a914a`, tree `04ed2d3f56c0c2ef28388e63a0b02bfaced03d79`, from `refs/heads/2026-12-11-snajpagent-portal-integration-managed`. The two locks agree on NAR `sha256-Q+Eakb3b3TGrfiZsEsh1MnCgw+G8i/+rn/Vjo78i00E=`. SSH confirmed the runtime, both defaults and both existing site leases before the local candidates were parked. Both dated feature checkouts are clean and the private stage island is detached at the candidate disabled commit. The lead owns the two lease pushes after runtime acceptance. [Runtime release](portal-source.md#cli-revive-retained-receipt-correction) · [SSH and captured comparison evidence](/tmp/s5-site-f3bf9d97.HUdVL75g/)

| Checkout under `worktrees/2026-12-11-snajpagent-portal-integration/` | Default or parent | Published lease | Local head | Local tree |
|---|---|---|---|---|
| `workspace` | `3865abbeca85b094c2702750b442d4ea5f7a5387` | `f580927a8858406e337ee61181b149540020454f` | `e827e418a16a4c1069c45ab4076109b7dd987bcb` | `1faa0cb2f14407ece36e4a681a86109ff687f5f7` |
| `vpsfree-cz-configuration` | `71c8a24f1373e1792a78066b6bedff065cbfd07d` | `f5c3282996c392724a4f5e0237dbd56f359c0ce1` | `53fabb144ac38d64fa733896c78b57defbd843ba` | `8f6ca5df2616301a3aee4298a1d0c6d438651f5c` |
| `vpsfree-cz-configuration-aitherdev-trial` | `53fabb144ac38d64fa733896c78b57defbd843ba` | Private stages | Detached at disabled commit | `8f6ca5df2616301a3aee4298a1d0c6d438651f5c` |

Under `refs/recovery/2026-12-11-snajpagent-portal-integration/`, the old feature heads are retained as `{workspace,configuration}-before-f3bf9d97-{local,published}`. The two new tips are retained as `{workspace,configuration}-f3bf9d97-publication-source`. The disabled commit and ten stage children use `aitherdev-2026-12-15-f3bf9d97-<stage>`. All existing refs and registered `049bfefb` roots remain protected. [Recovery refs and local heads](/tmp/s5-site-f3bf9d97.HUdVL75g/park.log) · [Stage map](/tmp/s5-site-f3bf9d97.HUdVL75g/stage-heads.tsv) · [Prior build receipt](rollout.md#december-15-enabled-generation-receipt)

- Workspace `f962530c47a7ce77cfa0998a9c88ebdc5958d931` changes the nested URL and runs `nix flake update vpsfree-dev-workspace/dev-workspace` with the existing qualified native override. `e827e418a16a4c1069c45ab4076109b7dd987bcb` replays the deployment checker and tests byte-for-byte. [Workspace command](/tmp/s5-site-f3bf9d97.HUdVL75g/prepare-workspace.sh) · [Full range diff](/tmp/s5-site-f3bf9d97.HUdVL75g/workspace-range.diff)
- Configuration `a151053d79d95721aff9026d751cc1b555e0189b` replays the reviewed runtime paths and operator guide. `c7b2ff17274da71146586dc4a4b44b28db5e7939` is the single `confctl inputs channel set --commit dev-workspace devWorkspace f3bf9d973d943263aa4bb81f8f8eaadf254a914a` commit. The generated lock and commit message were preserved verbatim. `53fabb144ac38d64fa733896c78b57defbd843ba` replays the disabled declaration and navigation. [Configuration command](/tmp/s5-site-f3bf9d97.HUdVL75g/prepare-configuration.sh) · [Full range diff](/tmp/s5-site-f3bf9d97.HUdVL75g/configuration-range.diff)
- Each enabled child inherits the candidate lock and reapplies the exact one-file patch to `cluster/cz.vpsfree/machines/aitherdev/dev-workspace-site.nix`. Hooks passed, with width advisories on the generated Confctl and existing fallback-write commit messages. The private stage checkout reused the frozen configuration hook bundle after verifying both Gemfiles and locks. The configuration guide and affected navigation are byte-identical to the prior lease. The site refresh adds no migrations or public prose. Runtime retains the exact `c16cc4a8` saved-scope unit and ordinary threadless Archive recovery section, with the prior Codex and shared migration lineage. [Stage replay](/tmp/s5-site-f3bf9d97.HUdVL75g/stage-replay.log) · [Runtime series](/tmp/s5-site-f3bf9d97.HUdVL75g/runtime-series)

Both complete ranges reconstructed their exact trees. The graph comparison against the published site tips changes only the runtime node. Relative to the defaults, the existing reviewed shared and native selections account for the remaining graph delta. Extension `eabf68d8`, shared `2281f315`, app native `a78fe113`, host stock native `a7c2d628`, Pi, Home Manager, Team catalog and both Codex 0.177.3 identities matched the retained evidence. The checker and six focused Ruby cases with 25 assertions passed. The checker and offline declaration and unit projections passed on all eleven exact source selections. The projections match `049bfefb`, including UID, helper and unit settings, GRUB, and the absence of managed authority in the disabled selection. [Graphs and quick checks](/tmp/s5-site-f3bf9d97.HUdVL75g/quick.log) · [Stage verification](/tmp/s5-site-f3bf9d97.HUdVL75g/stage-verification.log)

| Evaluated selection | Derivation under `/nix/store/` | Expected output under `/nix/store/` |
|---|---|---|
| Workspace `#default` | `ghd3rgnyd0ga472c9g69npfm2djlsq6b-dev-workspace-0.2.0.drv` | `614pvsj0jrkf8viswdchhlc4ybwrzc3v-dev-workspace-0.2.0` |
| Disabled Aitherdev | `zrfx5r50kqsmw3idkzb3lqj5qs1yxwar-nixos-system-aitherdev-26.11.20261211.66c57d8.drv` | `qyib55pm6mgxyv9bahgwbh9v62q5802i-nixos-system-aitherdev-26.11.20261211.66c57d8` |
| Rollback helper | Existing helper | `5pzrqssyskbbi66kv3zfc1f52pqwcif5-auto-rollback.rb` |

The exact app and disabled target evaluations ran offline with zero jobs and substitution disabled. The app needed its existing rooted Pi SDK source for import-from-derivation. Workspace profile `377` still points to the ordinary package on `c16cc4a8`. The running and booted system paths still match the earlier observation. First-use eligibility covers the earlier recorded evidence cut. Recheck registration, state, selected profile and saved-scope reader at the authorized cut. Runtime acceptance, candidate outputs and their independent roots, explicit approvals and the boot-safe writer fence remain gates. [Exact package evaluation](/tmp/s5-site-f3bf9d97.HUdVL75g/workspace-package.json) · [Disabled evaluation](/tmp/s5-site-f3bf9d97.HUdVL75g/configuration-target.json) · [Predecessor paths](/tmp/s5-site-f3bf9d97.HUdVL75g/active-predecessors.tsv) · [Pilot checklist](rollout.md)

## Site selection for runtime 2d4a1b73

Retain this checked profile 378 baseline while the resumed Archive removal correction is verified. Fork 9258 passed activation, resumed Send and reseal, then Ruby refused removal before writing a journal. Hold successor selection, site publication and build work until the lead releases an exact verified runtime. The lead owns both lease pushes. [Installed Fork run](portal-source.md#registered-fork-on-the-amended-browser-fixture) · [Rollout gates](rollout.md)

SSH verified published runtime `2d4a1b7346e5b3a6790e291257c3e8647b76a286`, tree `90d5a96390504491d8533e4eddf81a1381eb32c8`, on ordinary `4bb4ce70bfe7b843c4151c2c34383278923f11e7`. Both locks select NAR `sha256-89tF1GZ3Enp/ZXsppYypFSB0UNu9IJWld/F7zjWLB8k=`. The dated feature checkouts are clean on `2026-12-11-snajpagent-portal-integration`. Both portal comparisons record the exact default and local head. [Runtime review and provenance](portal-source.md#installed-supervisor-team-catalog-reuse) · [SSH and comparison receipts](/tmp/s5-site-2d4a1b73.Wr6PybE0/)

| Checkout under `worktrees/2026-12-11-snajpagent-portal-integration/` | Default or parent | Published lease | Local head | Tree |
|---|---|---|---|---|
| `workspace` | `de11be7e3a841c1ab2f1c15153c51296501022f9` | `f580927a8858406e337ee61181b149540020454f` | `90e63257612d229561b1af24857447ef17b0ff13` | `a87495c6caf3d9bdc62193dc310649e569e47b3b` |
| `vpsfree-cz-configuration` | `c7ca2ec0c78f14b5feeec5fde6e065b7e8413851` | `f5c3282996c392724a4f5e0237dbd56f359c0ce1` | `e63245c80531a1755c0059579fe61db19ef820e4` | `93761c6c23732ffa19658c38d1a86ed8028d3c24` |
| `vpsfree-cz-configuration-aitherdev-trial` | `e63245c80531a1755c0059579fe61db19ef820e4` | Private stages | Detached at disabled commit | `93761c6c23732ffa19658c38d1a86ed8028d3c24` |

Under `refs/recovery/2026-12-11-snajpagent-portal-integration/`, the candidate heads are `{workspace,configuration}-2d4a1b73-publication-source`. The two `*-before-2d4a1b73-local` refs retain `e827e418a16a4c1069c45ab4076109b7dd987bcb` and `53fabb144ac38d64fa733896c78b57defbd843ba`. The `*-before-2d4a1b73-published` refs retain both leases. The disabled base and its ten separate one-file children are saved as `aitherdev-2026-12-15-2d4a1b73-<stage>`. All 20 inventoried top-level `049bfefb` links still match and resolve. [Stage map](/tmp/s5-site-2d4a1b73.Wr6PybE0/stage-heads.tsv) · [Ref and retention checks](/tmp/s5-site-2d4a1b73.Wr6PybE0/final-verification.log)

- Workspace `9ded61c60b79cd1b56b7b3af51c0ee07b7d66d61` updates the nested URL and runs `nix flake update vpsfree-dev-workspace/dev-workspace` with the qualified native override. `90e63257612d229561b1af24857447ef17b0ff13` replays the site checker and tests byte-for-byte. [Workspace generator](/tmp/s5-site-2d4a1b73.Wr6PybE0/prepare-workspace.sh) · [Full branch comparison](/tmp/s5-site-2d4a1b73.Wr6PybE0/workspace-range.diff)
- Configuration `2f87acd91a22af0ab957701107df13eae2b8ffca` replays the runtime guide, `1492847c98c8181ab23ef34ce710990d555283f8` holds the generated lock and commit message from `confctl inputs channel set --commit dev-workspace devWorkspace 2d4a1b7346e5b3a6790e291257c3e8647b76a286`, and `e63245c80531a1755c0059579fe61db19ef820e4` replays the disabled declaration and navigation. The generator used exact Confctl source `a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17` with a retained ABI-compatible bundle and matching Gemfile lock and gemset. Overcommit passed, with width advisories in the Confctl and fallback-write commit messages. [Configuration generator](/tmp/s5-site-2d4a1b73.Wr6PybE0/prepare-configuration.sh) · [Full branch comparison](/tmp/s5-site-2d4a1b73.Wr6PybE0/configuration-range.diff) · [Stage replay](/tmp/s5-site-2d4a1b73.Wr6PybE0/stage-replay.log)

Complete branch trees reconstructed exactly. Compared with the parked feature tips, the only semantic input change is the runtime selection. The graphs keep shared `2281f315`, extension `eabf68d8`, qualified app native `a78fe113`, host stock native `a7c2d628`, Codex 0.177.3, the Team catalog, Pi and the effective Home Manager input. The site selections retain the prior migration lineage and guide text. Runtime retains the ordinary saved-scope unit, monitor reporting and Archive recovery. The checker and six focused Ruby tests passed with 25 assertions. All eleven stage checkers and offline projections passed. The projections match `f3bf9d97` except for source identities, including declaration bytes, UID, helper and sudo pairs, worker unit, GRUB and the disabled stage's absence of managed authority. The copied comparison script still names `049bfefb` in its final log line. The input used in this run was the [f3bf9d97 projection](/tmp/s5-site-f3bf9d97.HUdVL75g/stage-projection.json). [Graphs and quick checks](/tmp/s5-site-2d4a1b73.Wr6PybE0/quick.log) · [Stage verification](/tmp/s5-site-2d4a1b73.Wr6PybE0/stage-verification.log)

| Evaluated selection | Derivation under `/nix/store/` | Expected output under `/nix/store/` |
|---|---|---|
| Workspace `#default` | `zvhd6b0mhjcsb8vdl4y1k84gfnk1x7za-dev-workspace-0.2.0.drv` | `hfz9fjxn1zny10cgr9mz6i72bkzy2d7n-dev-workspace-0.2.0` |
| Disabled Aitherdev | `aivq1xq7kxmsmz131566pd5d5van35rm-nixos-system-aitherdev-26.11.20261211.66c57d8.drv` | `jqgx1ar4l51l7b8vxc1nm1v408w2i56d-nixos-system-aitherdev-26.11.20261211.66c57d8` |
| Rollback helper | Existing helper | `5pzrqssyskbbi66kv3zfc1f52pqwcif5-auto-rollback.rb` |

The exact evaluations used zero jobs, with substitution disabled and the existing Pi SDK context for the app. The paths in the table are evaluation results. The ordinary profile still resolves to 378 with policy 5 and no activation-transition FD. System generation 377 and the booted path still match the prior observation. First-use eligibility covers the recorded cut through that profile. Recheck registration, state and saved-scope reader at the approved cut and prove the boot and writer fence. The first check found the recorded Confctl executable missing. The follow-up verified and independently rooted the exact package and shell. Check realized outputs, independent roots and compatible withdrawal after build release. [Pinned tooling receipt](#pinned-confctl-tooling-readiness) [Evaluation command](/tmp/s5-site-2d4a1b73.Wr6PybE0/check-eval.sh) · [Workspace evaluation](/tmp/s5-site-2d4a1b73.Wr6PybE0/workspace-package.json) · [Disabled evaluation](/tmp/s5-site-2d4a1b73.Wr6PybE0/configuration-target.json) · [Predecessor receipt](/tmp/s5-site-2d4a1b73.Wr6PybE0/active-predecessors.tsv)

For a verified pin-only successor, recheck the two defaults and leases, confirm the successor's dependency and host contract deltas, and use the same two generators to replace the single pin in each series. Replay the downstream checker and declaration commits and use this stage map to reapply the ten one-file children. Capture fresh comparisons and reuse the exact prior proofs for unchanged inputs. Runtime acceptance, explicit deployment approval and the separately approved trial steps remain gates. [Trial checklist](rollout.md#prepare-before-any-deployment-claim)

### Pinned Confctl tooling readiness

On the clean disabled configuration checkout `e63245c80531a1755c0059579fe61db19ef820e4`, offline evaluation selected `2rdgk3384flm6400rp2jal9ar4f6rr7h-nix-shell.drv`. The exact Confctl output reappeared in the store before the recovery job. Its producing derivation and the shell's environment derivation both matched the prior receipts. The exact two-output dry plan requested zero jobs and emitted no build or substitution work.

| Independent Aitherdev root | Store output | Producing derivation | Closure paths |
|---|---|---|---|
| [gcroots/confctl-tooling-2d4a1b73.iOVQ9s0M/confctl](gcroots/confctl-tooling-2d4a1b73.iOVQ9s0M/confctl) | `/nix/store/glfjc2xdwkqygjq73zm766fgca3g31xw-confctl` | `zgy39b42svp3bxg5k7rf706hn4pbmdk4-confctl.drv` | 218 |
| [gcroots/confctl-tooling-2d4a1b73.iOVQ9s0M/shell](gcroots/confctl-tooling-2d4a1b73.iOVQ9s0M/shell) | `/nix/store/0mh6zsz2hd5c57rd2vgvv6i1cjfvzcdv-nix-shell-env` | `5zwm1a60hg9hrsb11igr9zlcv8nw5gwm-nix-shell-env.drv` | 288 |

Both links resolve and appear in Nix's root registry. All requisites are present. Offline `nix print-dev-env` confirms the checkout's shell selects the rooted executable. The wrapper's `--version` reports unknown; the exact derivation identifies the package, and the executable returned the expected `dev-workspace` channel at `2d4a1b73`. No app or system was realized. Keep both links through successor preparation and the authorized build window, then release them when all consumers have finished or the exact replacement roots are verified. [Tooling and root checks](gcroots/confctl-tooling-2d4a1b73.iOVQ9s0M/verification.log) · [Channel output](gcroots/confctl-tooling-2d4a1b73.iOVQ9s0M/channel.log)

## Site selection for runtime b3854b26

Published runtime `b3854b26f64f79f5b585c5eeef94558c55b2b448`, tree `827a82d26a8b318acca4c96bf8284223fb4ec5fe`, is one direct child of `2d4a1b7346e5b3a6790e291257c3e8647b76a286` on `4bb4ce70`. It changes only the Ruby Delete command and its adjacent tests. The complete 111-commit managed series retains ordinary saved-scope, Monitor and Archive recovery, the existing migration lineage and all dependency pins. The existing pinned Ruby red/green and Go writer/consumer results cover the exact runtime change. The forward test still uses the frozen `5b89f337` reader with the recorded recovery proofs. Installed Delete, the cold crossing and aggregate inventory timing still need acceptance. [Runtime review and checks](portal-source.md#managed-delete-after-resume) · [Complete history](/tmp/s5-site-b3854b26.iQQ6ngxZ/runtime-series) · [One-commit diff](/tmp/s5-site-b3854b26.iQQ6ngxZ/runtime-increment.patch)

| Checkout under `worktrees/2026-12-11-snajpagent-portal-integration/` | Default or parent | Published lease | Local head | Local tree |
|---|---|---|---|---|
| `workspace` | `de11be7e3a841c1ab2f1c15153c51296501022f9` | `f580927a8858406e337ee61181b149540020454f` | `1d66d8018db8c33b0880bc7a2a7663ca94d009cc` | `1a442f8fa9fb9dc8c03b2738a80a41331eeccf62` |
| `vpsfree-cz-configuration` | `c7ca2ec0c78f14b5feeec5fde6e065b7e8413851` | `f5c3282996c392724a4f5e0237dbd56f359c0ce1` | `67125e7472ce4dec72651d33cb1e2de1db52a546` | `51f9cf449c65a2572f380e0311fd949fef38934c` |
| `vpsfree-cz-configuration-aitherdev-trial` | `67125e7472ce4dec72651d33cb1e2de1db52a546` | Private stages | Detached at disabled commit | `51f9cf449c65a2572f380e0311fd949fef38934c` |

SSH confirmed the three defaults and published heads, and both site comparisons record these exact base/head pairs. Under `refs/recovery/2026-12-11-snajpagent-portal-integration/`, the local candidate heads are `{workspace,configuration}-b3854b26-publication-source`. The two `*-before-b3854b26-local` refs retain the accepted `2d4a1b73` heads, and `*-before-b3854b26-published` retain the current leases. The disabled base and ten children are `aitherdev-2026-12-15-b3854b26-<stage>`. All earlier recovery refs, the 20 inventoried top-level `049bfefb` links and the 44 two-level generation input registrations still resolve. [SSH, comparison and preservation receipts](/tmp/s5-site-b3854b26.iQQ6ngxZ/) · [Exact stage map](/tmp/s5-site-b3854b26.iQQ6ngxZ/stage-heads.tsv)

- Workspace `7d2c5b6f2d3a5ea76b2b6adc8a60b28e24c0d83e` updates the nested URL and runs `nix flake update vpsfree-dev-workspace/dev-workspace` with the managed native override. `1d66d8018db8c33b0880bc7a2a7663ca94d009cc` replays the site checker and tests byte-for-byte. [Workspace generator](/tmp/s5-site-b3854b26.iQQ6ngxZ/prepare-workspace.sh) · [Complete range diff](/tmp/s5-site-b3854b26.iQQ6ngxZ/workspace-range.diff)
- Configuration retains guide commit `2f87acd91a22af0ab957701107df13eae2b8ffca`. The pinned Confctl executable ran `confctl inputs channel set --commit dev-workspace devWorkspace b3854b26f64f79f5b585c5eeef94558c55b2b448` to generate `b5de0d19cb1cc246171d3870d325bb7ed25d0745`. The lock and commit message were preserved verbatim. `67125e7472ce4dec72651d33cb1e2de1db52a546` replays the disabled declaration and navigation. The ten private children each carry the exact one-file patch and inherit the disabled pin. Overcommit passed with width advisories on the generated Confctl and fallback-write commit messages. The private stage replay started after matching both Gemfiles and reusing the existing frozen configuration bundle. [Confctl generator](/tmp/s5-site-b3854b26.iQQ6ngxZ/prepare-configuration.sh) · [Complete range diff](/tmp/s5-site-b3854b26.iQQ6ngxZ/configuration-range.diff) · [Stage hooks](/tmp/s5-site-b3854b26.iQQ6ngxZ/stage-replay-recovery.log)

Both locked copies use NAR `sha256-4Xhtt6lfl5GWoq/iFity9yxvZlxvCeN2gjaukER0vUc=` and change only the runtime node relative to the accepted site baseline. The effective inputs retain shared `2281f315`, app native `a78fe113`, host stock native `a7c2d628`, extension `eabf68d8`, Codex 0.177.3, the Team catalog, Pi and the existing Home Manager and nixpkgs selections. The complete site ranges reconstruct their trees. The deployment checker and six focused Ruby cases passed with 25 assertions. All eleven stage checkers and zero-job projections passed, reproducing the exact prior declaration bytes, UID, helper and sudo pairs, worker unit, GRUB and the disabled stage's absence of managed authority. The navigation and operator guide retain their prior scope. [Quick checks and semantic graphs](/tmp/s5-site-b3854b26.iQQ6ngxZ/quick.log) · [Stage verification](/tmp/s5-site-b3854b26.iQQ6ngxZ/stage-verification.log)

| Evaluated selection | Derivation | Expected output |
|---|---|---|
| Workspace | `/nix/store/08iszjyaklvbdy3fkp9knw6c19zczr1f-dev-workspace-0.2.0.drv` | `/nix/store/nm5zv4vkfhrl3mq1nvq65fma6hxf0rni-dev-workspace-0.2.0` |
| Disabled Aitherdev | `/nix/store/1bb8cawic8c4kgnzw2hf6lhyj2j56wch-nixos-system-aitherdev-26.11.20261211.66c57d8.drv` | `/nix/store/x29q44qmp1d5nl4gjx27min1m3pldglz-nixos-system-aitherdev-26.11.20261211.66c57d8` |
| Rollback helper | Retained helper | `/nix/store/5pzrqssyskbbi66kv3zfc1f52pqwcif5-auto-rollback.rb` |

The exact evaluations used zero jobs and disabled substitution. Profile 378, running system 377 and the booted path still match the recorded predecessor. Existing first-use evidence applies through the recorded observation. Recheck registration, state, selected profile and reader, actual boot selection and writer exclusion at the approved cut. Combined affected review, installed runtime acceptance, lead publication and build releases, exact realized outputs and independent roots, explicit deployment approval and scoped trial approvals remain gates. [App evaluation](/tmp/s5-site-b3854b26.iQQ6ngxZ/workspace-package.json) · [Disabled evaluation](/tmp/s5-site-b3854b26.iQQ6ngxZ/configuration-target.json) · [Final verification](/tmp/s5-site-b3854b26.iQQ6ngxZ/final-verification.log) · [Rollout](rollout.md)

## Site selection for runtime 30fb1ff3

Published runtime `30fb1ff3090de58ac461fa125b064442ed9f512a`, tree `166bf8b9033f6fc345a86363af50c3d7b5e07df7`, is one direct child of `b3854b26f64f79f5b585c5eeef94558c55b2b448` on `4bb4ce70`. The two inventory-specific clock changes are accompanied by their focused Go test and a short Archive recovery note. Ordinary inventory clocks, saved-scope, Monitor and Archive recovery, migration lineage and dependency pins retain their prior scope across the complete 112-commit managed series. The existing pinned Ruby and Go controls cover both aggregate timeouts. Fork 19861 proved the Delete correction on `b3854b26`. The installed cold crossing still needs the corrected private policy-4 reader `1ce1e1ca`, including aggregate duration inside the 120-second command. [Runtime review and checks](portal-source.md#stopped-inventory-deadlines-after-fork-19861) · [Private reader](portal-source.md#private-policy-4-inventory-deadline-replay) · [Complete history](/tmp/s5-site-30fb1ff3.SErVqh5u/runtime-series) · [One-commit diff](/tmp/s5-site-30fb1ff3.SErVqh5u/runtime-increment.patch)

| Checkout under `worktrees/2026-12-11-snajpagent-portal-integration/` | Default or parent | Published lease | Local head | Local tree |
|---|---|---|---|---|
| `workspace` | `de11be7e3a841c1ab2f1c15153c51296501022f9` | `f580927a8858406e337ee61181b149540020454f` | `0b7194f128f440376ff1c286ee96720a86b44fd1` | `fcc68c8c1d53e52e66dd870e69326fb87fd28c9a` |
| `vpsfree-cz-configuration` | `c7ca2ec0c78f14b5feeec5fde6e065b7e8413851` | `f5c3282996c392724a4f5e0237dbd56f359c0ce1` | `35b6c2dc054ddc704dc928dc7cefcfbc4efc7998` | `be1ac3e4786acfb0957dd7334b79502b305b8f30` |
| `vpsfree-cz-configuration-aitherdev-trial` | `35b6c2dc054ddc704dc928dc7cefcfbc4efc7998` | Private stages | Detached at disabled commit | `be1ac3e4786acfb0957dd7334b79502b305b8f30` |

SSH confirmed the three defaults and published heads, and both site comparisons record these exact base/head pairs. Under `refs/recovery/2026-12-11-snajpagent-portal-integration/`, the local candidate heads are `{workspace,configuration}-30fb1ff3-publication-source`. The two `*-before-30fb1ff3-local` refs retain the accepted `b3854b26` heads, and `*-before-30fb1ff3-published` retain the current leases. The disabled base and ten children are `aitherdev-2026-12-15-30fb1ff3-<stage>`. All earlier recovery refs, the 20 inventoried top-level `049bfefb` links and the 44 two-level generation input registrations still resolve. [SSH, comparison and preservation receipts](/tmp/s5-site-30fb1ff3.SErVqh5u/) · [Exact stage map](/tmp/s5-site-30fb1ff3.SErVqh5u/stage-heads.tsv)

- Workspace `64506ac0787eb9fd3b44f25ca7cb8864d7c5b363` updates the nested URL and runs `nix flake update vpsfree-dev-workspace/dev-workspace` with the managed native override. `0b7194f128f440376ff1c286ee96720a86b44fd1` replays the site checker and tests byte-for-byte. [Workspace generator](/tmp/s5-site-30fb1ff3.SErVqh5u/prepare-workspace.sh) · [Complete range diff](/tmp/s5-site-30fb1ff3.SErVqh5u/workspace-range.diff)
- Configuration retains guide commit `2f87acd91a22af0ab957701107df13eae2b8ffca`. The rooted pinned Confctl shell ran `confctl inputs channel set --commit dev-workspace devWorkspace 30fb1ff3090de58ac461fa125b064442ed9f512a` to generate `18035487de5cfc67dcb3f69a0ec0437d09dab1d8`. The lock and commit message were preserved verbatim. `35b6c2dc054ddc704dc928dc7cefcfbc4efc7998` replays the disabled declaration and navigation. The ten private children each carry the exact one-file patch and inherit the disabled pin. Overcommit passed with width advisories on the generated Confctl and fallback-write commit messages. The private stage replay started after matching both Gemfiles and reusing the existing frozen configuration bundle. [Pinned shell command](/tmp/s5-site-30fb1ff3.SErVqh5u/run-configuration.sh) · [Confctl generator](/tmp/s5-site-30fb1ff3.SErVqh5u/prepare-configuration.sh) · [Complete range diff](/tmp/s5-site-30fb1ff3.SErVqh5u/configuration-range.diff) · [Stage hooks](/tmp/s5-site-30fb1ff3.SErVqh5u/stage-replay.log)

Both locked copies use NAR `sha256-ExcYIFaHvdw7V8jK4FiBqwUwhwF5AZJuYqTgLiHsupg=` and change only the runtime node relative to the accepted site baseline. The effective inputs retain shared `2281f315`, app native `a78fe113`, host stock native `a7c2d628`, extension `eabf68d8`, Codex 0.177.3, the Team catalog, Pi and the existing Home Manager and nixpkgs selections. The complete site ranges reconstruct their trees. The deployment checker and six focused Ruby cases passed with 25 assertions. All eleven stage checkers and zero-job projections passed, reproducing the exact prior declaration bytes, UID, helper and sudo pairs, worker unit, GRUB and the disabled stage's absence of managed authority. The navigation and operator guide are byte-identical to the prior site selection. The site series add no migration, and the managed runtime retains the inherited Codex 0010 migration provenance and schema-8 tracking fixture. [Quick checks and semantic graphs](/tmp/s5-site-30fb1ff3.SErVqh5u/quick.log) · [Stage verification](/tmp/s5-site-30fb1ff3.SErVqh5u/stage-verification.log) · [Runtime docs](/tmp/s5-site-30fb1ff3.SErVqh5u/runtime-docs) · [Migration disposition](/tmp/sj-inventory-budget.GccR9fNP/complete.migrations)

| Evaluated selection | Derivation | Expected output |
|---|---|---|
| Workspace | `/nix/store/hbp91pfsy1ziqfbi8r3x886flg95qzqm-dev-workspace-0.2.0.drv` | `/nix/store/svz54fqw69j60skcvacyjxj5j6apfb9m-dev-workspace-0.2.0` |
| Disabled Aitherdev | `/nix/store/hw152ym47i7jvk3qnda3jl4b88jfh1yc-nixos-system-aitherdev-26.11.20261211.66c57d8.drv` | `/nix/store/g404g55z7axszdy90p5mf8hgh39q6wri-nixos-system-aitherdev-26.11.20261211.66c57d8` |
| Rollback helper | Retained helper | `/nix/store/5pzrqssyskbbi66kv3zfc1f52pqwcif5-auto-rollback.rb` |

The exact evaluations used zero jobs and disabled substitution. Profile 378, running system 377 and the booted path still match the recorded predecessor. Existing first-use evidence applies through the recorded observation. Recheck registration, state, selected profile and reader, actual boot selection and writer exclusion at the approved cut. Combined affected review, installed runtime acceptance, lead publication and build releases, exact realized outputs and independent roots, explicit deployment approval and scoped trial approvals remain gates. [App evaluation](/tmp/s5-site-30fb1ff3.SErVqh5u/workspace-package.json) · [Disabled evaluation](/tmp/s5-site-30fb1ff3.SErVqh5u/configuration-target.json) · [Final verification](/tmp/s5-site-30fb1ff3.SErVqh5u/final-verification.log) · [Rollout](rollout.md)

## Site selection for runtime ff15dc6e

Published runtime `ff15dc6ec38fdb7f39f06ed53feeb334b192acda`, tree `f85b5506b5dc6ed90cc29919916daa6596bf0cfc`, is one direct child of `30fb1ff3090de58ac461fa125b064442ed9f512a` on `4bb4ce70`. Its two paths are the native STATE consumer in `sessionview/irc_linux.go` and the adjacent test. The complete 113-commit managed series matches the production owner's receipt, and an independent index reconstructed the exact tree. Package pins, migrations, ordinary saved-scope, Monitor and Archive recovery, and repository docs are unchanged by this delta. The existing pinned tests and the rooted native-pair control cover the decoded role states, original-ID Send lookup and exact release. The installed IRC path still needs acceptance. The separately approved stopped-only crossing uses `30fb1ff3` and `1ce1e1ca`, with no IRC traffic in that fixture. [Runtime and pair proof](portal-source.md#managed-irc-connection-status-from-native-state) · [113-commit series](/tmp/s5-site-ff15dc6e.O6WjD65d/runtime-series) · [Full branch patch](/tmp/s5-site-ff15dc6e.O6WjD65d/runtime-full.patch) · [Full changed-file inventory](/tmp/s5-site-ff15dc6e.O6WjD65d/runtime-files) · [Exact incremental patch](/tmp/s5-site-ff15dc6e.O6WjD65d/runtime-increment.patch) · [Two-path inventory](/tmp/s5-site-ff15dc6e.O6WjD65d/runtime-increment-files) · [Earlier stopped-only crossing](portal-source.md#registered-stopped-only-crossing-on-30fb1ff3)

| Checkout under `worktrees/2026-12-11-snajpagent-portal-integration/` | Default or parent | Published lease | Local head | Local tree |
|---|---|---|---|---|
| `workspace` | `4f9dd6bc986aff686737c1c9230f6a3313a4c1ae` | `f580927a8858406e337ee61181b149540020454f` | `4cbf83949eff30077d593410bc08cf14ce2a043b` | `c3b8ded730d975e8c6a69a43b3937f7bf9083ec6` |
| `vpsfree-cz-configuration` | `c7ca2ec0c78f14b5feeec5fde6e065b7e8413851` | `f5c3282996c392724a4f5e0237dbd56f359c0ce1` | `32cde8d8aaa082d072921990d3f63f3b1f35f8fa` | `3bcae501e7391d9d5d3e05e25801d1bb71df703c` |
| `vpsfree-cz-configuration-aitherdev-trial` | `32cde8d8aaa082d072921990d3f63f3b1f35f8fa` | Private stages | Detached at disabled commit | `3bcae501e7391d9d5d3e05e25801d1bb71df703c` |

SSH confirmed the three defaults and published heads, and both site comparisons record these exact base/head pairs. Workspace master advanced from `de11be7e` to `4f9dd6bc` by one tracking-only commit. The runtime dependencies and checker files stayed byte-identical. The two existing site commits were replayed on the new default with the same generated lock, and the final app evaluation matches the first byte for byte. The first local checkpoint is retained as `workspace-ff15dc6e-before-default-refresh`. [Tracking delta and replay](/tmp/s5-site-ff15dc6e.O6WjD65d/workspace-tracking-default-range.diff) Under `refs/recovery/2026-12-11-snajpagent-portal-integration/`, the local candidate heads are `{workspace,configuration}-ff15dc6e-publication-source`. The two `*-before-ff15dc6e-local` refs retain the accepted `30fb1ff3` heads, and `*-before-ff15dc6e-published` retain the current leases. The disabled base and ten children are `aitherdev-2026-12-15-ff15dc6e-<stage>`. All earlier recovery refs, the 20 inventoried top-level `049bfefb` links and the 44 two-level generation input registrations still resolve. [SSH, comparison and preservation receipts](/tmp/s5-site-ff15dc6e.O6WjD65d/) · [Exact stage map](/tmp/s5-site-ff15dc6e.O6WjD65d/stage-heads.tsv)

- Workspace `adcd99b7d6aa7301c133ebb193236597c08ea93b` updates the nested URL and runs `nix flake update vpsfree-dev-workspace/dev-workspace` with the managed native override. `4cbf83949eff30077d593410bc08cf14ce2a043b` replays the site checker and tests byte-for-byte. [Workspace generator](/tmp/s5-site-ff15dc6e.O6WjD65d/prepare-workspace.sh) · [Complete range diff](/tmp/s5-site-ff15dc6e.O6WjD65d/workspace-final-publication.diff)
- Configuration retains guide commit `2f87acd91a22af0ab957701107df13eae2b8ffca`. The rooted pinned Confctl shell ran `confctl inputs channel set --commit dev-workspace devWorkspace ff15dc6ec38fdb7f39f06ed53feeb334b192acda` to generate `48d788738f38dd9503cbb31e7b117b48292afbc3`. The lock and commit message were preserved verbatim. `32cde8d8aaa082d072921990d3f63f3b1f35f8fa` replays the disabled declaration and navigation. The ten private children each carry the exact one-file patch and inherit the disabled pin. Overcommit passed with width advisories on the generated Confctl and fallback-write commit messages. The private stage replay started after matching both Gemfiles and reusing the existing frozen configuration bundle. [Pinned shell command](/tmp/s5-site-ff15dc6e.O6WjD65d/run-configuration.sh) · [Confctl generator](/tmp/s5-site-ff15dc6e.O6WjD65d/prepare-configuration.sh) · [Complete range diff](/tmp/s5-site-ff15dc6e.O6WjD65d/configuration-range.diff) · [Stage hooks](/tmp/s5-site-ff15dc6e.O6WjD65d/stage-replay.log)

Both locked copies use NAR `sha256-WsbX/yz7bD42htSIdZdDjEKfHSlZ1PVnXn+PLxwrTE0=` and change only the runtime node relative to the accepted site baseline. The effective inputs retain shared `2281f315`, app native `a78fe113`, host stock native `a7c2d628`, extension `eabf68d8`, Codex 0.177.3, the Team catalog, Pi and the existing Home Manager and nixpkgs selections. The complete site ranges reconstruct their trees. The deployment checker and six focused Ruby cases passed with 25 assertions. All eleven stage checkers and zero-job projections passed, reproducing the exact prior declaration bytes, UID, helper and sudo pairs, worker unit, GRUB and the disabled stage's absence of managed authority. The navigation and operator guide are byte-identical to the prior site selection. The site series add no migration, and the managed runtime retains the inherited Codex 0010 migration provenance and schema-8 tracking fixture. [Quick checks](/tmp/s5-site-ff15dc6e.O6WjD65d/quick.log) · [Final workspace lock graph](/tmp/s5-site-ff15dc6e.O6WjD65d/workspace-final-eval.log) · [Stage verification](/tmp/s5-site-ff15dc6e.O6WjD65d/stage-verification.log) · [Runtime docs](/tmp/s5-site-ff15dc6e.O6WjD65d/runtime-docs) · [Inherited migration disposition](/tmp/sj-inventory-budget.GccR9fNP/complete.migrations) · [IRC migration delta](/tmp/s5-site-ff15dc6e.O6WjD65d/runtime-migration-delta)

| Evaluated selection | Derivation | Expected output |
|---|---|---|
| Workspace | `/nix/store/6z02c9mfv07sc57ilrl95kjhnzngr8ap-dev-workspace-0.2.0.drv` | `/nix/store/svpa65ffn7wnm0lbkbs0ii6dx52xgp2w-dev-workspace-0.2.0` |
| Disabled Aitherdev | `/nix/store/g0y08v88h0xz4gclpvi1ijb3i1b5irzc-nixos-system-aitherdev-26.11.20261211.66c57d8.drv` | `/nix/store/gbxjpg4h58i63s2mkmx7f10hsnv3mv2v-nixos-system-aitherdev-26.11.20261211.66c57d8` |
| Rollback helper | Retained helper | `/nix/store/5pzrqssyskbbi66kv3zfc1f52pqwcif5-auto-rollback.rb` |

The exact evaluations used zero jobs and disabled substitution. Profile 378, running system 377 and the booted path still match the recorded predecessor. Existing first-use evidence applies through the recorded observation. Recheck registration, state, selected profile and reader, actual boot selection and writer exclusion at the approved cut. Combined affected review, installed runtime acceptance, lead publication and build releases, exact realized outputs and independent roots, explicit deployment approval and scoped trial approvals remain gates. [App evaluation](/tmp/s5-site-ff15dc6e.O6WjD65d/workspace-package.json) · [Disabled evaluation](/tmp/s5-site-ff15dc6e.O6WjD65d/configuration-target.json) · [Final verification](/tmp/s5-site-ff15dc6e.O6WjD65d/final-verification.log) · [Rollout](rollout.md)

## Site selection for runtime 22b928a6

Published runtime `22b928a6c4984940e40dc8057eb892524f699da0`, tree `f58eda57f593201f037aeb300066bd91201a50c4`, contains 114 managed commits over ordinary `e3fc8d53af681f0d11db1cce69da376e914797f7` and 118 commits from `c16cc4a8`. The two-file Team watch correction follows the profile 379 replay. The real Team lock and watch controls passed nine normal and nine race tests. Shared `639ec14d381d9fc77087f3cb94d156ba6e1c41a6` is published with its hosted check passed. All eleven shared commits are patch-equivalent and retain the managed conversation bytes and ordinary Daybreak client. The runtime keeps one shared pin and one app asset cut to v129. The new site ranges add no migrations, and the inherited Codex 0010 migration keeps its existing provenance. [Runtime correction](portal-source.md#team-lock-recheck-invalidates-the-armed-irc-watch) · [Runtime series](/tmp/s5-site-profile-379.wyZVSTD2/runtime-with-watch.series) · [Complete history](/tmp/s5-site-profile-379.wyZVSTD2/complete-with-watch.series) · [Complete patch](/tmp/s5-site-profile-379.wyZVSTD2/complete-with-watch.patch) · [Changed paths](/tmp/s5-site-profile-379.wyZVSTD2/runtime-paths) · [Migration disposition](/tmp/s5-site-profile-379.wyZVSTD2/final.migrations) · [Docs](/tmp/s5-site-profile-379.wyZVSTD2/final.docs) · [Shared replay](/tmp/s5-codex-web-profile-379.LMSEhK1d/result.md)

| Dated checkout | Exact default | Published lease | Local head | Local tree |
|---|---|---|---|---|
| `workspace` | `8707615c6a03ed44fc4c115ea4758a0c3e6ed586` | `f580927a8858406e337ee61181b149540020454f` | `6df041ab3e8a0e4b90126830507353082b4273e7` | `bd91a12264036bed69ccd7434fa6d6c41f7eace5` |
| `vpsfree-cz-configuration` | `7c990cab1f92c0135a99d7de82112edfa97a90bc` | `f5c3282996c392724a4f5e0237dbd56f359c0ce1` | `6a353fd7687050213f361125302ead0731267eaa` | `6a59eed6554e5a06cfe7cc0e621e624ed8ec3385` |

Fresh SSH readback confirmed both defaults and both leases. The repository comparisons capture the listed base and head. Under `refs/recovery/2026-12-11-snajpagent-portal-integration/`, the candidate heads are `workspace-22b928a6-publication-source` and `configuration-22b928a6-publication-source`. Earlier local and published heads are retained at `workspace-before-profile-379-{local,published}` and `vpsfree-cz-configuration-before-profile-379-{local,published}`. The stage checkout is detached at the disabled head. Disabled and its ten one-file children are recorded under `aitherdev-2026-12-15-22b928a6-<stage>`. [Workspace comparison](/tmp/s5-site-profile-379.wyZVSTD2/workspace-capture.log) · [Configuration comparison](/tmp/s5-site-profile-379.wyZVSTD2/configuration-capture.log) · [SSH and prior roots](/tmp/s5-site-profile-379.wyZVSTD2/pre-release.md) · [Exact stage map](rollout.md#prepared-source-identities-and-evidence)

- Workspace commit `3ee3e1e6a35bc4f160648ca17cbd5485718d0efe` uses one scoped `nix flake update vpsfree-dev-workspace/dev-workspace` with the managed native override. The second commit restores the exact checker and Ruby cases. [Complete workspace range](/tmp/s5-site-profile-379.wyZVSTD2/workspace-series) · [Full diff](/tmp/s5-site-profile-379.wyZVSTD2/workspace-full.patch) · [Prior comparison](/tmp/s5-site-profile-379.wyZVSTD2/workspace-range.diff)
- Configuration commit `bfe45cfab6972c737eba2fefb79fed38a2a6ff71` restores the verified guide and navigation. The rooted pinned shell ran one `confctl inputs channel set --commit dev-workspace devWorkspace 22b928a6c4984940e40dc8057eb892524f699da0` to generate `da5f72c29e44b6a61c32e4829ada9aa4df0035eb` with the original generator message. The third commit wires the unchanged disabled declaration. The ten private stage patches and both managed site guides match the prior evidence. Overcommit passed with text-width advisories on the generated pin and fallback-write commit. [Complete configuration range](/tmp/s5-site-profile-379.wyZVSTD2/configuration-series) · [Full diff](/tmp/s5-site-profile-379.wyZVSTD2/configuration-full.patch) · [Prior comparison](/tmp/s5-site-profile-379.wyZVSTD2/configuration-range.diff) · [Replay and hooks](/tmp/s5-site-profile-379.wyZVSTD2/stage-replay.log)

Both locked copies use NAR `sha256-BOAl8fbtbiv4lv6iwuP/KmBBBBYWohCD0wa+XoAfCm0=`. Compared with the parked candidate, the semantic graph changes only the runtime and shared input. The app still selects native `a78fe113`, the host selects stock `a7c2d628`, and the extension, Codex 0.177.3, Team catalog, Pi, Home Manager and nixpkgs selections match the prior evidence. Both complete diffs reconstruct their exact trees. Six Ruby cases passed with 25 assertions. The checker and zero-job projections passed for all eleven pairs. The projections preserve exact declaration bytes, UID, sudo and helper scope, worker unit, and GRUB and Pi settings. The disabled base emits none of the managed authority, sudo helper or unit. [Graph, syntax and Ruby checks](/tmp/s5-site-profile-379.wyZVSTD2/quick.log) · [Eleven projections](/tmp/s5-site-profile-379.wyZVSTD2/stage-verification.log)

| Evaluated selection | Derivation | Expected output |
|---|---|---|
| App | `/nix/store/n4p2qbya8d3hdkmfzy9bn4bn750p88yl-dev-workspace-0.2.0.drv` | `/nix/store/f2yfvl9v7m9jifrwjw0g3r1gvpbhzfyg-dev-workspace-0.2.0` |
| Disabled Aitherdev | `/nix/store/slgwy1r04lhwz5wj3q0s4fva4zihw299-nixos-system-aitherdev-26.11.20261211.66c57d8.drv` | `/nix/store/06jlpri93m7dkzs0c4c8v57dkdmr6xav-nixos-system-aitherdev-26.11.20261211.66c57d8` |
| Rollback helper | Retained output | `/nix/store/5pzrqssyskbbi66kv3zfc1f52pqwcif5-auto-rollback.rb` |

The exact app and disabled identities were evaluated offline with zero jobs. Both derivations and the exact runtime and shared sources are independently registered under `gcroots/aitherdev-profile-379-wyZVSTD2`. Earlier source, build and rollback roots stay retained. Profile 379 and retained 378, system 377 and the booted path remain the cutover baseline. Installed acceptance, combined affected review, lead publication and build releases, rooted realized outputs, and the approved pre-cut and live checks remain gates. [App evaluation](/tmp/s5-site-profile-379.wyZVSTD2/workspace-package.json) · [Disabled evaluation](/tmp/s5-site-profile-379.wyZVSTD2/configuration-target.json) · [Build handoff](/tmp/s5-site-profile-379.wyZVSTD2/build-handoff.md)

## Site selection for runtime 5ce24a41

The published runtime is `5ce24a410dc38aa652d3e165717eb52b94aaa6d7`, tree `a9f775abcefe97d0108a215e82e8195bee51017e`, hosted Check `49592111600/1` passed, direct child of `22b928a6c4984940e40dc8057eb892524f699da0` on profile 379 ordinary `e3fc8d53af681f0d11db1cce69da376e914797f7`. The three Go paths change the stopped inventory SQLite connection lifecycle and its regression test. The complete series contains 115 managed commits over the ordinary baseline and 119 from `c16cc4a8`. Review `01a27a6c` covers the prior exact shared, runtime, site and stage sources. The stopped-seal owner reported green pinned normal and race checks and 15 Ruby cases with 201 assertions. The separate stopped-only crossing uses private reader `ed6dae5e97b6a698e793a3e32987ffc8ee2a15c4` on `1ce1e1ca`, with its own qualification and installed acceptance. [Production and reader proof](portal-source.md#stopped-inventory-delivery-seal-after-fork-21637) · [Prior review](state.md) · [Exact runtime delta](/tmp/s5-site-5ce24a41.9x4wjKpc/runtime-delta.patch) · [Managed series](/tmp/s5-site-5ce24a41.9x4wjKpc/runtime-series) · [Complete history](/tmp/s5-site-5ce24a41.9x4wjKpc/runtime-complete-series) · [Complete managed patch](/tmp/s5-site-5ce24a41.9x4wjKpc/runtime-full.patch)

| Dated checkout | Exact default | Published lease | Local head | Local tree |
|---|---|---|---|---|
| `workspace` | `8707615c6a03ed44fc4c115ea4758a0c3e6ed586` | `f580927a8858406e337ee61181b149540020454f` | `43b39e08d1ee943f722e847ded03784854c6f86f` | `39c7a32ba44cda57275833b639eafbb47efc202d` |
| `vpsfree-cz-configuration` | `7c990cab1f92c0135a99d7de82112edfa97a90bc` | `f5c3282996c392724a4f5e0237dbd56f359c0ce1` | `9a512ac37562d6e15ef7db18e5553d85e04d0c40` | `e2d6777afafa912c50c6322e1d1e5fb94fd77d54` |

Fresh SSH readback confirmed unchanged defaults and both leases. The repository comparisons capture the listed base and head. Under `refs/recovery/2026-12-11-snajpagent-portal-integration/`, the candidate heads are `workspace-5ce24a41-publication-source` and `configuration-5ce24a41-publication-source`. The earlier clean local and published heads are retained at `workspace-before-5ce24a41-{local,published}` and `vpsfree-cz-configuration-before-5ce24a41-{local,published}` alongside the original `22b928a6` refs. Disabled and its ten matching children have distinct `aitherdev-2026-12-15-5ce24a41-<stage>` refs and exact detached generation checkouts. [Workspace comparison](/tmp/s5-site-5ce24a41.9x4wjKpc/workspace-capture.log) · [Configuration comparison](/tmp/s5-site-5ce24a41.9x4wjKpc/configuration-capture.log) · [Exact stage map](rollout.md#prepared-source-identities-and-evidence)

- Workspace `1474f4d5d2713debb8546f0752737e3a563e0d1d` uses one scoped `nix flake update vpsfree-dev-workspace/dev-workspace` with the managed native override. Its second commit carries the same checker and Ruby cases. [Complete workspace range](/tmp/s5-site-5ce24a41.9x4wjKpc/workspace-series) · [Full diff](/tmp/s5-site-5ce24a41.9x4wjKpc/workspace-full.patch) · [Prior comparison](/tmp/s5-site-5ce24a41.9x4wjKpc/workspace-range.diff)
- Configuration `4f02c3e2609507ed19c9ac8a6f55459f8211e1c6` restores the verified guide and navigation. The rooted shell ran one `confctl inputs channel set --commit dev-workspace devWorkspace 5ce24a410dc38aa652d3e165717eb52b94aaa6d7` to generate `1f0303a44fd50ea3ec5b2032b4d92ec7c7ffde8f` with the preserved generator message. The third commit wires the unchanged disabled declaration. Ten private stage children have the same direct one-file patches. Standard hooks passed with text-width advisories on the generated pin and retained fallback-write message. [Complete configuration range](/tmp/s5-site-5ce24a41.9x4wjKpc/configuration-series) · [Full diff](/tmp/s5-site-5ce24a41.9x4wjKpc/configuration-full.patch) · [Prior comparison](/tmp/s5-site-5ce24a41.9x4wjKpc/configuration-range.diff) · [Replay and hooks](/tmp/s5-site-5ce24a41.9x4wjKpc/stages-replay.log)

Both locked copies use NAR `sha256-ht+wiIip8EJ9Lq12+KmVPTgXLabi3WayeO9gDGjwpTo=`; the only semantic change from the prior site is the runtime node. Shared `639ec14d`, app native `a78fe113`, host stock `a7c2d628`, extension, Codex 0.177.3, Team catalog, Pi, Home Manager and nixpkgs selections match. Both full site diffs reconstruct their trees. Six Ruby cases passed with 25 assertions. The final checker and all eleven zero-job projections agree with the prior stage proofs for exact declaration bytes, UID, scoped helpers and sudo, manual units, GRUB and Pi. Disabled produces no managed declaration, helper grant or unit. The site guide and navigation retain prior text. No new migration appears in the site or runtime delta. Inherited Codex 0010 retains its prior forward-only provenance. [Graph, syntax and Ruby checks](/tmp/s5-site-5ce24a41.9x4wjKpc/quick.log) · [Projection comparison](/tmp/s5-site-5ce24a41.9x4wjKpc/stage-verification.log) · [Current docs inventory](/tmp/s5-site-5ce24a41.9x4wjKpc/runtime-docs) · [Prior migration disposition](/tmp/s5-site-profile-379.wyZVSTD2/final.migrations)

| Evaluated selection | Derivation | Expected output |
|---|---|---|
| App | `/nix/store/6zdcxww7j7sa7dxd3avcy39vaixb80b1-dev-workspace-0.2.0.drv` | `/nix/store/da5pmr04djxqym811nzq09v3nnqkkyjc-dev-workspace-0.2.0` |
| Disabled Aitherdev | `/nix/store/mzwcm6pkhi1ns276fsidq8lrsg2abg0m-nixos-system-aitherdev-26.11.20261211.66c57d8.drv` | `/nix/store/0jb7a64jdn9i5v1281amyxv404yjjbwl-nixos-system-aitherdev-26.11.20261211.66c57d8` |
| Rollback helper | Retained output | `/nix/store/5pzrqssyskbbi66kv3zfc1f52pqwcif5-auto-rollback.rb` |

The runtime source and exact app and all eleven host derivations are registered under `gcroots/aitherdev-5ce24a41-9x4wjKpc`. All guarded dry plans passed. [Metadata and plan receipt](/tmp/s5-site-5ce24a41.9x4wjKpc/point-of-use/result.md) The common rollback derivation, exact shared source, vendor, Confctl shell, qualified native, Pi and Codex inputs and older roots remain available. The candidate outputs remain pending the authorized build. Installed acceptance, affected review, lead publication and build releases, actual realized declarations and withdrawal, and the approved pre-cut and live checks remain gates. [Root and build handoff](/tmp/s5-site-5ce24a41.9x4wjKpc/build-handoff.md)

## Site selection for runtime 81cfb44b

Published runtime `81cfb44b2b53de193affb45aadf11d957b49bac2`, tree `13eb8beb2a29ad6d5378074ebc7921b4b0477c63`, is a direct child of `5ce24a41` on ordinary profile 379 runtime `e3fc8d53af681f0d11db1cce69da376e914797f7`. The seven-path correction admits the managed archive null selector through the typed shared preflight decoder and exposes the existing retained-binding iterator to Ruby recovery. Its tests accompany the correction. Pi behavior, grants, clocks, pins and recovery guides retain the reviewed scope. The complete series contains 116 managed commits and 120 from `c16cc4a8`. Review `01a27a9a` covers the prior exact cut. The matching private policy-4 reader is `fb8c37472a07ed55ece0397e4226f0e8ad9a3014`, tree `d25d5451a31dad29b97682aa7757aa8de3dad790` on `ed6dae5e`. Its qualification and crossing remain separately scoped. [Runtime correction](portal-source.md#managed-archive-recognition-in-shared-package-preflight) · [Exact delta](/tmp/s5-site-81cfb44b.3zNa7Ehu/runtime-delta.patch) · [Changed paths](/tmp/s5-site-81cfb44b.3zNa7Ehu/runtime-delta.paths) · [Managed series](/tmp/s5-site-81cfb44b.3zNa7Ehu/runtime-series) · [Complete history](/tmp/s5-site-81cfb44b.3zNa7Ehu/runtime-complete-series) · [Managed branch patch](/tmp/s5-site-81cfb44b.3zNa7Ehu/runtime-full.patch)

| Dated checkout | Exact default | Published lease | Local head | Local tree |
|---|---|---|---|---|
| `workspace` | `8707615c6a03ed44fc4c115ea4758a0c3e6ed586` | `f580927a8858406e337ee61181b149540020454f` | `35e2f23a47aa3d9a75224c854115e69863fa75e4` | `b5b1484c184d3891fd7aee827995c71076a0b643` |
| `vpsfree-cz-configuration` | `7c990cab1f92c0135a99d7de82112edfa97a90bc` | `f5c3282996c392724a4f5e0237dbd56f359c0ce1` | `3905ddd514dbe67210933007daad1be3c7976798` | `5e6fac550103e5855a601680b6696c9b53556744` |

Fresh SSH readback confirmed both defaults and both leases. The captured comparisons and independently reconstructed full diffs bind those exact bases and heads. Under `refs/recovery/2026-12-11-snajpagent-portal-integration/`, the local candidate refs are `workspace-81cfb44b-publication-source` and `configuration-81cfb44b-publication-source`. The earlier local and published heads are retained at `workspace-before-81cfb44b-{local,published}` and `vpsfree-cz-configuration-before-81cfb44b-{local,published}`. Disabled and the ten exact one-file children have distinct `aitherdev-2026-12-15-81cfb44b-<stage>` refs. The previous refs and roots stay retained. [Workspace comparison](/tmp/s5-site-81cfb44b.3zNa7Ehu/workspace-capture.log) · [Configuration comparison](/tmp/s5-site-81cfb44b.3zNa7Ehu/configuration-capture.log) · [Exact stage map](rollout.md#prepared-source-identities-and-evidence)

- Workspace `018c3499103e29ecad216149b26edfc7bb386aa0` uses one scoped `nix flake update vpsfree-dev-workspace/dev-workspace` with the qualified native override. Its second commit retains the checker and tests byte for byte. [Series](/tmp/s5-site-81cfb44b.3zNa7Ehu/workspace-series) · [Full diff](/tmp/s5-site-81cfb44b.3zNa7Ehu/workspace-full.patch) · [Prior comparison](/tmp/s5-site-81cfb44b.3zNa7Ehu/workspace-range.diff)
- Configuration `c388f1fe8c94ed68f758b11c84db6c5c0278c03b` restores the verified guide and navigation. The rooted shell ran one `confctl inputs channel set --commit dev-workspace devWorkspace 81cfb44b2b53de193affb45aadf11d957b49bac2` to generate `36ed142764b31ba32a1c01d31431726f3df2b1de` with the preserved generator message. The third commit wires the prior disabled declaration. The ten private children retain identical one-file patches. Standard hooks passed with the existing text-width advisories. [Series](/tmp/s5-site-81cfb44b.3zNa7Ehu/configuration-series) · [Full diff](/tmp/s5-site-81cfb44b.3zNa7Ehu/configuration-full.patch) · [Prior comparison](/tmp/s5-site-81cfb44b.3zNa7Ehu/configuration-range.diff) · [Stage replay](/tmp/s5-site-81cfb44b.3zNa7Ehu/stages-replay.log)

The two locks select NAR `sha256-k8Lqo1zJP1pBQvykLdVZMQliOa3DmJjF3pwbky01qCc=`. Compared with `5ce24a41`, the semantic graph changes the runtime node only. Shared `639ec14d`, app native `a78fe113`, host stock `a7c2d628`, Codex 0.177.3, the Team catalog, extension, Pi, Home Manager and nixpkgs selections match. Both full patches reconstruct the exact trees. Six Ruby cases passed with 25 assertions. The prior eleven declaration checks remain applicable to the byte-identical stage patches and unchanged module context. The inherited Codex 0010 migration keeps its forward-only provenance. No new migration or guide change appears in this delta. [Source and graph checks](/tmp/s5-site-81cfb44b.3zNa7Ehu/quick.log) · [History and migration inventory](/tmp/s5-site-81cfb44b.3zNa7Ehu/runtime-migrations) · [Prior stage evidence](site-selection-a233d82f.md#site-selection-for-runtime-5ce24a41)

The final checker and eleven projections passed. The exact app and disabled derivations and the published runtime source are independently rooted. The zero-job pass joined at the qualification handoff. Ordinary profile 380 and new defaults arrived before the resume. The remaining ten host evaluations and guarded plans are parked with this predecessor. Independent affected review `01a27b02-7ab8-7e40-b617-ee9dff7233d5` accepted these sources and hosted Check `49615408635/1` passed. Installed acceptance, site publication, build release and approved pre-cut checks remain gates. [Review disposition](state.md) · [Hosted Check](https://github.com/aither64/dev-workspace/actions/runs/49615408635/attempts/1) · [Profile 380 hold](rollout.md#december-15-profile-380-baseline-refresh) · [Pause receipt](/tmp/s5-site-81cfb44b.3zNa7Ehu/point-of-use/pause.md) · [Build handoff](/tmp/s5-site-81cfb44b.3zNa7Ehu/build-handoff.md)

## Site selection for runtime 1d8936a6

Published runtime `1d8936a632a75b0cb3e63e6cd7c12660e93885c1`, tree `99afafd0df48e8a47e9288e45b21f4c0314aa492`, preserves the ordinary profile 380 runtime `4eb548b0b8b555b689d18074b080f55b8facbb50` and selects shared `2fb88e148acb1eb17ff89f1bdd228a1ccbab6ffb` on `ce42c501`. The replay retains working-session lookup during plan replacement and protects the first queued Team assignment at idle shutdown. Managed stopped inventory keeps the strict tracking authority and companion records. Codex 0.177.3, the exact 18-path Codex selection, qualified app native `a78fe113`, host stock `a7c2d628`, and the separately reviewed stopped-only pair retain their recorded scope. No new site migration. Inherited Codex 0010 remains forward-only. [Complete runtime history](/tmp/s5-site-profile-380.fWfmvTbo/runtime.complete.series) · [Runtime diff](/tmp/s5-site-profile-380.fWfmvTbo/runtime.full.patch) · [Replay comparison](/tmp/s5-site-profile-380.fWfmvTbo/runtime.range-diff) · [Migrations](/tmp/s5-site-profile-380.fWfmvTbo/runtime.migrations) · [Shared replay](/tmp/s5-site-profile-380.fWfmvTbo/shared.review.md)

| Dated checkout | Exact default | Published lease | Local head | Local tree |
|---|---|---|---|---|
| `workspace` | `c7ca0e9ddfbae9de4b183771228c60efcad18cef` | `f580927a8858406e337ee61181b149540020454f` | `5af39f2a8e0cc32800ba9ad79f138d68ddb255b6` | `eddeb568286e5f02f5b3e9c53adf7aac93b9c2e2` |
| `vpsfree-cz-configuration` | `d0c51cff37a8372db59b88074bc2c1c9e45edc7a` | `f5c3282996c392724a4f5e0237dbd56f359c0ce1` | `32c244ea687245c6938331946a992e2b761ba939` | `a947331bddde71ac903abfa5b43343c6b46cd6f5` |

Fresh SSH readback confirmed both defaults and both leases. The complete diffs reconstruct both candidate trees. Under `refs/recovery/2026-12-11-snajpagent-portal-integration/`, the local candidate refs are `workspace-1d8936a6-publication-source` and `configuration-1d8936a6-publication-source`. Earlier local and published heads are retained at `workspace-before-profile-380-{local,published}` and `vpsfree-cz-configuration-before-profile-380-{local,published}`. Disabled and the ten exact one-file children have distinct `aitherdev-2026-12-15-1d8936a6-<stage>` refs. [Exact stage map](rollout.md#prepared-source-identities-and-evidence) · [Workspace comparison](/tmp/s5-site-profile-380.fWfmvTbo/workspace-capture.log) · [Configuration comparison](/tmp/s5-site-profile-380.fWfmvTbo/configuration-capture.log)

- Workspace `fd7aab2779f41dd362823040cca5768f5125f130` uses one scoped `nix flake update vpsfree-dev-workspace/dev-workspace` with the qualified native override. Its second commit retains the checker and tests byte for byte. [Series](/tmp/s5-site-profile-380.fWfmvTbo/workspace-series) · [Full diff](/tmp/s5-site-profile-380.fWfmvTbo/workspace-full.patch) · [Prior comparison](/tmp/s5-site-profile-380.fWfmvTbo/workspace-range.diff)
- Configuration `3aa09005da7cec54596b4eefb641817e01d57645` restores the verified guide and navigation. The rooted shell ran one `confctl inputs channel set --commit dev-workspace devWorkspace 1d8936a632a75b0cb3e63e6cd7c12660e93885c1` to generate `92a0ec798b162f2153d12047d478acf0511842df` with the generator message. The third commit wires the prior disabled declaration. The ten private children retain identical one-file patches. Standard hooks passed with the existing text-width advisories. [Series](/tmp/s5-site-profile-380.fWfmvTbo/configuration-series) · [Full diff](/tmp/s5-site-profile-380.fWfmvTbo/configuration-full.patch) · [Prior comparison](/tmp/s5-site-profile-380.fWfmvTbo/configuration-range.diff) · [Stage replay](/tmp/s5-site-profile-380.fWfmvTbo/stages-replay.log)

Both locks select runtime NAR `sha256-MeipNELI7C+RxiNQb1894ADPMflpAIIEFCdurdjgjfM=`. The scoped graph preserves the ordinary `vpsadminServices` pin `45290472` from configuration master and the unrelated input nodes. Six Ruby cases passed with 25 assertions. The prior declaration checks remain applicable to the byte-identical stage patches and unchanged module context. The exact app and all eleven host derivations and guarded plans passed. The published sources are accepted for offline build. The lead published both site heads and released realization at 20:02 UTC. [Metadata and plan receipt](/tmp/s5-site-profile-380.fWfmvTbo/point-of-use/result.md) · [Release](rollout.md#december-15-offline-site-build-release) [Source and graph checks](/tmp/s5-site-profile-380.fWfmvTbo/quick.log) · [Prior site selection](site-selection-a233d82f.md#site-selection-for-runtime-81cfb44b) · [Profile 380 first-use and rollback baseline](rollout.md#december-15-profile-380-baseline-refresh)

The released offline build joined exit 0 at 20:39:54 UTC. The app, eleven exact toplevels, rollback and both levels of 44 generation input roots verified. All five withdrawal comparisons and the normalized boot comparison passed. Live cutover remains separately gated. [Exact output identities](rollout.md#december-15-profile-380-offline-build-receipt) · [Build and root receipt](gcroots/aitherdev-profile-380-fWfmvTbo/result.md)

## Site selection for runtime 99c65ebc

Published runtime `99c65ebc7b42910c49bbbb449168f22ff38f32ea`, tree `8c5184aed4dd970184c138e9ae3a5515ce8fc91a`, descends from deployed profile 381 runtime `a6d1257dbd6857b2eae2c1f2b3264370a60c0829`. The three-file ordinary delta preserves Goal controls across recovery. The 116 managed patches match the prior range, and all 124 commits from `c16cc4a8` are recorded. The shared `2fb88e14` pin, v129 assets, Go vendor, native `a78fe113`, Codex 0.177.3 and host stock native retain their prior identities. No new migration or guide change. Inherited Codex 0010 remains forward-only. [Runtime review](/tmp/s5-site-profile-381.4wvZnB3G/runtime.review.md) · [Complete history](/tmp/s5-site-profile-381.4wvZnB3G/runtime.complete.series) · [Runtime diff](/tmp/s5-site-profile-381.4wvZnB3G/runtime.full.patch) · [Managed replay comparison](/tmp/s5-site-profile-381.4wvZnB3G/runtime.range-diff) · [Migration inventory](/tmp/s5-site-profile-381.4wvZnB3G/runtime.migrations)

| Dated checkout | Exact master base | Published site lease | Local head | Local tree |
|---|---|---|---|---|
| `workspace` | `50e7480a07ec10b6fcdf5608dede218963a3ad33` | `5af39f2a8e0cc32800ba9ad79f138d68ddb255b6` | `c7ca277a38bda68a1e0b14ba1f1d6b8d2788aa59` | `e19faae4435355f2e0219d30e54ba7a6006d418d` |
| `vpsfree-cz-configuration` | `2bb6d35880e70b8f35e771c5b41a9e2d98d08327` | `32c244ea687245c6938331946a992e2b761ba939` | `2dbc72f1edab89cada975fad67c0b67c4d25eadd` | `b23070e4b3c0a9adceebcb9149e372fd14452803` |

The two source histories are linear from the exact published masters. Workspace has two owning commits and configuration has three. The workspace source retains current tracking. Configuration inherits the exact `vpsadminServices` pin `1e3980d4` from master. The deployed workspace `f632bdf2` and configuration `b0dd3c77` remain in recovery refs. The successor runtime itself contains deployed `a6d1257d`. The two site trees and all eleven stage trees match the pre-correction packet exactly. Normal hooks ran. The final workspace has one scoped runtime selection and the checker. The configuration has one generated `confctl inputs channel set --commit dev-workspace devWorkspace 99c65ebc7b42910c49bbbb449168f22ff38f32ea` and the existing guide and disabled/navigation patches. Both locks select runtime NAR `sha256-aapfz6lfHxr+W/tjk7pifpJwWLqHUmY3H1MPwCntQ2s=`. The six Ruby cases passed with 25 assertions. The semantic graph preserves unrelated nodes and both complete diffs reconstruct the exact candidate trees. [Workspace history](/tmp/s5-site-profile-381.4wvZnB3G/workspace-series) · [Workspace patch](/tmp/s5-site-profile-381.4wvZnB3G/workspace-full.patch) · [Configuration history](/tmp/s5-site-profile-381.4wvZnB3G/configuration-series) · [Configuration patch](/tmp/s5-site-profile-381.4wvZnB3G/configuration-full.patch) · [Quick checks](/tmp/s5-site-profile-381.4wvZnB3G/quick.log)

Under `refs/recovery/2026-12-11-snajpagent-portal-integration/`, the candidate refs are `workspace-99c65ebc-publication-source` and `configuration-99c65ebc-publication-source`. Earlier local and published refs use `*-before-profile-381-{local,published}`. Deployed and current defaults use `*-profile-381-{deployed,upstream}`. The eleven generation source refs are `aitherdev-2026-12-15-99c65ebc-<stage>`. All ten enabled children have identical one-file patches and matching read withdrawals. Existing profile 380 builds, boot and recovery receipts remain held. [Exact stage and checkout map](/tmp/s5-site-profile-381.4wvZnB3G/sources.tsv) · [Stage history](/tmp/s5-site-profile-381.4wvZnB3G/stages-replay.log) · [Recovery refs](/tmp/s5-site-profile-381.4wvZnB3G/recovery-before) · [Prior site selection](site-selection-a233d82f.md#site-selection-for-runtime-1d8936a6)

Independent review `01a27b92` cleared the corrected heads. SSH then confirmed Goal controls integration at runtime master `a6d1257d`, workspace `027d2da3` and configuration `cc22585d`. The reviewed pin and site patch projection preserves all workspace package source paths and reconstructs the exact reviewed configuration tree. The lead published both exact reviewed feature heads under those leases at 21:27:40 and 21:27:49 UTC. The SSH readbacks confirm the published heads and the comparisons retain their frozen bases. A later integration can replay the linear series when explicitly released. [Integrated default comparison](/tmp/s5-site-profile-381.4wvZnB3G/integration-equivalence.log)

Offline release `7c22e267` produced the verified app and matching disabled generation at 22:06:19 UTC. The ten enabled stage sources, derivations and original dry plans are retained for the Ruby-only successor decision. The realized disabled generation and preconditions for the first hop are recorded in the rollout. [App and disabled generation](gcroots/aitherdev-profile-381-4wvZnB3G/result.md) · [Rooted stage derivations](gcroots/aitherdev-profile-381-4wvZnB3G/derivation-roots) · [Current rollout](rollout.md#december-15-profile-381-offline-verification)

## Site selection for runtime 9d3ef4e6

Published runtime `9d3ef4e6033957528e75aafb0489ce0b9eac9319` has tree `562b55fe2b54f04eab709f920a0de800c7b154f2` and parent `99c65ebc7b42910c49bbbb449168f22ff38f32ea`. SSH confirmed the managed branch at 21:59:55 UTC. It preserves the deployed profile 381 Goal controls fix and carries the locked restoration scope through the terminal call. The delta is `libexec/workspace-host` and three Ruby test files. The 117 managed commits on ordinary `a6d1257d` and all 125 commits from `c16cc4a8` are retained. The inherited forward-only Codex 0010 migration remains in the reviewed series. These site commits add no migrations. The first installation selects one corrected app and matching disabled system. The verified `99c65ebc` disabled pair stays available for evidence and recovery. [Runtime coverage](portal-source.md#managed-recovery-scope-through-terminal-restoration) · [Runtime delta](/tmp/s5-site-terminal-restore.BHbfHuVO/runtime-delta.patch) · [Complete history](/tmp/s5-site-terminal-restore.BHbfHuVO/runtime-complete-series) · [Managed full diff](/tmp/sj-terminal-restore.BFDu98Mk/production.complete-diff) · [Retained migration inventory](/tmp/s5-site-profile-381.4wvZnB3G/runtime.migrations)

| Checkout | Exact base | Published lease | Local head | Local tree |
|---|---|---|---|---|
| `workspace` | `027d2da387bd0ce2cbb652c354ca110d4bef4790` | `c7ca277a38bda68a1e0b14ba1f1d6b8d2788aa59` | `218a808b55d0fc54077364e629dd0e75964cebc2` | `16426f3bfb4a57a9148117ef46b4f45374ec7109` |
| `vpsfree-cz-configuration` | `cc22585dbc82a70370ce48f9500e996da676203e` | `2dbc72f1edab89cada975fad67c0b67c4d25eadd` | `5c32d7c2db91b5e124fb623de5f282a8a4d3a156` | `feb96b99aee80cc52ccffe78ea43ef9340a6e8c7` |

At the local source checkpoint `2026-12-15T22:16:48Z`, the workspace has two owning commits and configuration has three directly on the verified current masters. Workspace uses `nix flake update vpsfree-dev-workspace/dev-workspace` with its qualified native override. Configuration uses `confctl inputs channel set --commit dev-workspace devWorkspace 9d3ef4e6033957528e75aafb0489ce0b9eac9319` under the rooted pinned shell and retains the generated message exactly. The comparison to the previous site cut shows the runtime node change and ordinary workspace tracking. The workspace Ruby checks passed six cases and 25 assertions. The deployment checker, guide and Nix parse passed. Configuration inherits `vpsadminServices` `1e3980d4`. Both locks select NAR `sha256-4spa1UzAbBzrBuaioa1wA6WwqOFcLCgv/cy0s0gbvew=`. Shared `2fb88e14`, qualified app native `a78fe113`, stock host native `a7c2d628`, Codex 0.177.3, the catalog and Go vendor input retain their existing scope. [Workspace series](/tmp/s5-site-terminal-restore.BHbfHuVO/workspace-series) · [Workspace full patch](/tmp/s5-site-terminal-restore.BHbfHuVO/workspace-full.patch) · [Configuration series](/tmp/s5-site-terminal-restore.BHbfHuVO/configuration-series) · [Configuration full patch](/tmp/s5-site-terminal-restore.BHbfHuVO/configuration-full.patch) · [Workspace comparison](/tmp/s5-site-terminal-restore.BHbfHuVO/workspace-range.diff) · [Configuration comparison](/tmp/s5-site-terminal-restore.BHbfHuVO/configuration-range.diff) · [Quick checks](/tmp/s5-site-terminal-restore.BHbfHuVO/quick.log)

Each of the ten detached enabled commits directly follows the disabled commit and reproduces the exact prior one-file patch. The declared provision, fixed, Team, selectable and fallback withdrawal pairs match the prior approved source bytes. The runtime host module and helper sources are unchanged. Reuse prior semantic projections for this source comparison and verify exact corrected derivations and generation custody. Under `refs/recovery/2026-12-11-snajpagent-portal-integration/`, the prior published refs are `workspace-before-9d3ef4e6-published` and `configuration-before-9d3ef4e6-published`. Current refs are `workspace-9d3ef4e6-publication-source` and `configuration-9d3ef4e6-publication-source`, confirmed default refs use `*-9d3ef4e6-default`, and stage refs use `aitherdev-2026-12-15-9d3ef4e6-<stage>`. [Workspace refs](/tmp/s5-site-terminal-restore.BHbfHuVO/workspace-recovery-refs) · [Configuration refs](/tmp/s5-site-terminal-restore.BHbfHuVO/configuration-recovery-refs) · [Stage map](/tmp/s5-site-terminal-restore.BHbfHuVO/sources.tsv) · [Hook and patch checks](/tmp/s5-site-terminal-restore.BHbfHuVO/stages-replay.log)

The first batch prioritizes the corrected app, disabled host, schema 1, provision-read and fixed read/write. Use the existing operator and recovery guides. Confirm the actual Confctl machine list, toplevel and rollback in the dry plans and preserve the isolated real user ID for generation roots. Realization requires combined review, lead release and the serial handoff. [Build preparation](/tmp/s5-site-terminal-restore.BHbfHuVO/build-handoff.md) · [Prior verified disabled receipt](gcroots/aitherdev-profile-381-4wvZnB3G/result.md)

Affected review `01a27bca` accepted the exact sources with no findings, and the hosted runtime check passed. The lead published workspace `218a808b` and verified its comparison at 22:24:02 UTC. Configuration master advanced to `57e292f8b1f5db8eda561a12b1cfabd2e630f29d` over `cc22585d`. The update changes only the `vpsadminWebui` locked revision to `15851b6a`. Its consumer `cz.vpsfree/vpsadmin/int.vpsadmin-webui1` selects `vpsadmin-webui`. Aitherdev selects `nixos-stable`, `home-manager`, `llm-agents` and `dev-workspace`. Each input, host module, channel and follows mapping for Aitherdev is unchanged. The reviewed exact config head `5c32d7c2` and its toplevel selection can remain as reviewed. A later authorized integration should account for the newer default and its updated configuration revision metadata. The configuration feature lease was `2dbc72f1` at that read. The lead subsequently published and verified exact `5c32d7c2` at 22:26:48 UTC and refreshed the comparison. Neither exact site head has a hosted run listed. Release `f1198cfa` covers the offline app and eleven generations after the Team owner joins and releases capacity. Deployment and activation preparation move to Wednesday December 16 Amsterdam time. [SSH readback](/tmp/s5-site-terminal-restore.BHbfHuVO/configuration-webui-drift.ssh) · [Single-node lock change](/tmp/s5-site-terminal-restore.BHbfHuVO/configuration-webui-drift.patch) · [Graph comparison](/tmp/s5-site-terminal-restore.BHbfHuVO/configuration-webui-graph) · [Actual consumers](/tmp/s5-site-terminal-restore.BHbfHuVO/configuration-webui-consumers)

The offline build on the exact published heads joined successfully at 23:34:43 UTC. The corrected app, all eleven actual host generations and the five provisioning and withdrawal checks are recorded, with both levels of every generation input independently verified. Keep the actual generation handles through deployment. The live steps retain their own approval requirements. See the [current target date](rollout.md). [Build result](gcroots/aitherdev-9d3ef4e6-BHbfHuVO/result.md) · [Final command map](gcroots/aitherdev-9d3ef4e6-BHbfHuVO/final.command-inputs.tsv) · [Current rollout](rollout.md#december-16-corrected-aitherdev-offline-verification)

## Thursday profile 382 selection for runtime 99c96929

Runtime `99c969292c844cd3c9c811f18d9bfe5752654967` on ordinary
`27fb1af1` passed affected review `01a27e19` and was verified on the
managed branch over SSH. Both site locks match its exact published NAR.
The replay keeps the approved app native `a78fe113`, the shared
`2fb88e14` selection, Codex 0.177.3, the extension, Pi and follows.
Configuration inherits the unrelated WebUI pin from its current base.
The previous site branch heads are preserved under recovery refs.

| Source | SSH default base | Private head | Tree |
| --- | --- | --- | --- |
| Workspace | `558f2f1937be9890dbf8a64cc75e57023161b413` | `4dc6433a6683df5d550ab22c0534e789913c64dd` | `da2bfe17a6f082eb9edc5df6a8eee850d697e40f` |
| Disabled configuration | `eb415222d2a219728861e75cb98d4bc1f6396016` | `d750adbed3fa17667eca9493253815031bedc34d` | `9f13c0c2221774ec6362d32bcc7c9d4352740191` |

The four private children are schema 1 `2b86c8da`, provision-read
`a849b464`, fixed-read `bb767164` and fixed-write `365b4ea7`.
Each rebuilds the exact prior declaration change on the refreshed
disabled base. All five authority, helper and unit projections match
the corresponding reviewed outputs. The fixed pair differs only in
gateway mode. The deployment checker, its six Ruby cases, semantic
lock checks, configuration hooks and sealed parent checksum check
passed. There are no new migrations or repeated pins. The static
authority comparison reuses the earlier detailed check.
[Review packet and complete diffs](/tmp/s5-site-profile-382.YozcB1NV/result.md)
· [Private commits](/tmp/s5-site-profile-382.YozcB1NV/sources.tsv)
· [Prior static check](gcroots/aitherdev-9d3ef4e6-BHbfHuVO/thursday-first-use-static-inputs.md)

The zero-job preflight joined exit 0 at 09:27:38 UTC on December 16.
The app and five host derivations, common machine-list derivation and
published runtime source are independently registered under
`gcroots/aitherdev-99c96929.xMxDWtyl/`. The cache-aware and offline
plans agree on 67 app jobs, zero machine-list jobs and ten per host,
with 93 distinct prospective jobs and zero fetches or protected
jobs. The additional stage-2 init job is the exact prior disabled
reconciliation input. Profile 382 and predecessor 381, system 377 and
the separately booted system matched before and after preparation.
All earlier site, trial and rollback roots stay held. The six optional
stages remain historical on the old pair. The new sources and plans
are held for affected review and explicit release before build. The
listed outputs are predictions and the Confctl generation handles
will come from their exact registrations.
[Command and input ledger](/tmp/s5-site-profile-382.YozcB1NV/planned-command-inputs.tsv)
· [Dry plan](/tmp/s5-site-profile-382.YozcB1NV/point-of-use/plan-summary.tsv)
· [New derivation roots](/tmp/s5-site-profile-382.YozcB1NV/final-derivation-roots)
· [Original profile custody](/tmp/s5-site-profile-382.YozcB1NV/profile-382-root.verified)

### Verified Thursday profile 382 outputs

Reviewer0 accepted the source packet in `01a27e2f`. The lead published
the exact workspace and disabled configuration heads at 09:33:25 and
09:33:41 UTC. The runtime's CI attempt `49761059141/1` passed. The one
released guarded batch joined exit 0 at 10:02:09 UTC. The actual
`fjlf8wiw` app and all five generations replace the dry-plan predictions
for Thursday. The fixed-write and fixed-read worker authority, helper and
provider match through withdrawal. All 20 generation input pairs, the
independent output roots and original 382 and 377 recovery links passed
their final readback.
[Actual command map](gcroots/aitherdev-99c96929.xMxDWtyl/final.command-inputs.tsv) · [Result and plan comparison](gcroots/aitherdev-99c96929.xMxDWtyl/result.md) · [Generation roots](gcroots/aitherdev-99c96929.xMxDWtyl/generation-input-roots.tsv)

The unchanged sealed parent accepted both inert child inputs on the
actual declarations and refused the crossed cases. The installed read
checks and all three later pair predicates passed. The maintenance
window still needs actual custody, approvals, boot and reader identity,
quiet/writer checks and bound admin access. The earlier 381 pair and six
optional generations remain historical with their evidence and roots.
[Static gate](gcroots/aitherdev-99c96929.xMxDWtyl/thursday-first-use-static-inputs.md) · [Current rollout](rollout.md#december-16-profile-382-offline-verification)

## December 16 retained-inventory refresh

The accepted runtime correction is `a5c6e3d775ceffe1eb127f0cbb397c9dea8cadb3`
on `99c96929`. The workspace and configuration locks select the same
source and NAR `sha256-slhElpj3TnhVkfeMXbuNtfdSI67WKyWabACy6JZnN8w=`.
Each site cut is one direct normal pin commit over its exact prior
published head. The older feature refs and disabled generation remain
in recovery custody. The lead accepted this incremental deployment cut.

| Repository | Preserved head | Successor | Tree |
| --- | --- | --- | --- |
| Workspace | `4dc6433a6683df5d550ab22c0534e789913c64dd` | `26978039e0e5d4026b3162aa19b15acf35b14325` | `6c280e4fdeeb714b5e0eb273797ddc62e3326f3e` |
| Disabled configuration | `d750adbed3fa17667eca9493253815031bedc34d` | `5a5376b5d8cb1f3b83c4dde6bc24b9dc5d88b71a` | `a4347d9e55484b71cbeb533ee746b7587613b28e` |

Both lock graphs matched the prior accepted graphs apart from the one
runtime selection. Confctl's generated commit passed the normal hooks
with its expected message-width warning. The paired deployment checker
passed the same Aitherdev selector and exact runtime agreement. The source
refresh used the published heads. The new defaults' workspace tracking
and configuration `vpsadminServices` input changes were outside this cut.
[Paired checker and lock identity](gcroots/aitherdev-a5c6e3d7.ZNzQXNHN/paired-check.log)

The guarded offline build ran from 11:10:46 to 11:16:11 UTC and joined
exit 0. The dry plans and actual build agreed on 67 app jobs and ten
ordinary disabled-host jobs, with zero unplanned or protected jobs and
zero fetches. The app `zxdzrzaa` verified at 11:13:09 UTC. The line
`portal 99c96929` in the app log names the retained static assets and
saved-scope reference used by the reused verifier. Those source files
and the Ruby launcher are identical on the successor, and the rooted
app derivation and app metadata select actual `a5c6e3d7`. The lead's
passive SH check passed in 3.273 seconds on the exact composed app.
[Actual app metadata](gcroots/aitherdev-a5c6e3d7.ZNzQXNHN/workspace-package.json) · [Plan and job limits](gcroots/aitherdev-a5c6e3d7.ZNzQXNHN/plan-summary.tsv)

Disabled `2wrwj89m` registered at zero jobs as
`2026-12-16--12-15-04` in its clean `5a5376b5` checkout. It embeds the
successor source identities, preserves the boot comparison and exact
rollback helper, and carries no managed declaration, helper rule or
worker template. Its independent system link, Confctl toplevel and all
four two-level input roots passed. System 378 and app profile 382 remained
selected through the build. System 377 and all earlier registered
generations remain in custody. The lead owns the successor switch.
[Exact disabled command map](gcroots/aitherdev-a5c6e3d7.ZNzQXNHN/disabled.command-inputs.tsv) · [Generation roots](gcroots/aitherdev-a5c6e3d7.ZNzQXNHN/generation-input-roots.tsv)

The four private declaration commits are schema 1 `4efc39f2`,
provision-read `032eb77f`, fixed-read `145f2884` and fixed-write
`342197d3`. Each has the new disabled commit as its direct parent and
carries the exact previously reviewed declaration patch. The existing
zero-job comparator matched all declaration bytes, digests, helpers,
scope, sudo rules, templates and the fixed withdrawal settings. All
four derivations are independently rooted. Each offline plan admits
four ordinary jobs, with zero fetches, protected or unfamiliar jobs.
The outputs remain planned until the separate follow-on realization and
zero-job Confctl registrations.
[Private source bindings](gcroots/aitherdev-a5c6e3d7.ZNzQXNHN/private-stages.tsv) · [Authority projection](gcroots/aitherdev-a5c6e3d7.ZNzQXNHN/follow-on-authority.tsv) · [Exact derivations and output plans](gcroots/aitherdev-a5c6e3d7.ZNzQXNHN/follow-on-stages-selection.json)

## December 16 Pi preflight refresh

The paired site cut selects published runtime
`582bfde1c132aee9333466712bd6f3bca0143a0a` with common NAR
`sha256-A3gVp99I+Lbg/IECLs4ouhsF+GCq0Dens90wuSdGWFU=`.
The workspace `f31ae80a507af7a469b3fb1aa14279ea5ee17baf` and
configuration `66717d39ad19624e9ddb69992641179b56ee9702` preserve
their immediately preceding deployment cuts as direct parents. The
paired checker and exact lock comparisons passed. The lead accepted
the bounded runtime review disposition before build.
[Paired check](gcroots/aitherdev-582bfde1.ImyUwpHP/paired-check.log)

The app and disabled build started concurrently at 11:33:42 UTC and
joined exit 0 at 11:36:07 UTC. Each ran one job at a time with two cores.
They realized 67 app jobs and five ordinary disabled host jobs, with
zero fetches, protected or unfamiliar jobs. The exact composed app is
`7q3m509d`. The disabled toplevel `7073z7ly` registered at zero jobs as
`2026-12-16--12-34-37`. Its four two-level input registrations,
independent roots, boot comparison and disabled authority checks passed.
The prior live baseline at batch terminal was system 379 and profile 382.
Retain systems 379, 378 and 377 and the earlier rooted app and stages
for recovery. The reused static verifier's `portal 99c96929` line
names its original embedded asset and saved-scope references. Those
source files and launcher are unchanged. The actual metadata and final
app receipt bind `582bfde1`.
[Actual disabled map](gcroots/aitherdev-582bfde1.ImyUwpHP/disabled.command-inputs.tsv) · [Output and generation inputs](gcroots/aitherdev-582bfde1.ImyUwpHP/generation-input-roots.tsv)

The four private direct children `11b09726`, `0d0b1ecf`,
`81dbecf3` and `430fbb9b` replay the same one-file declaration diffs
byte for byte. The projected declarations, helpers, sudo rules, manual
templates, boot and provider inputs match the reviewed comparisons.
Four rooted plans each admit four ordinary jobs and zero fetches.
Preparation joined at 11:36:26 UTC. Realization and registration use
their own window after the live switch.
[Private source map](gcroots/aitherdev-582bfde1.ImyUwpHP/private-stages.tsv) · [Authority projection](gcroots/aitherdev-582bfde1.ImyUwpHP/follow-on-authority.tsv) · [Exact planned outputs](gcroots/aitherdev-582bfde1.ImyUwpHP/follow-on-stages-selection.json)

The lead's disabled switch joined on system 380 and profile 383, with
the original Codex and all 261 panes preserved. The separate private
batch ran from 11:42:22 to 11:46:54 UTC and joined exit 0. First-use
bindings were ready at 11:44:41 UTC. Every stage realized four
approved jobs and registered at zero jobs. Both system links, the
numbered 380 link, the actually booted system and the selected app
matched throughout the private batch.

| Stage | Actual Confctl generation, Amsterdam time | System store prefix |
| --- | --- | --- |
| Disabled | `2026-12-16--12-34-37` | `7073z7ly` |
| Schema 1 | `2026-12-16--12-43-17` | `7xnvps67` |
| Provision read | `2026-12-16--12-43-18` | `rh5dlhr1` |
| Fixed read and withdrawal | `2026-12-16--12-45-40` | `4qzhnl76` |
| Fixed write | `2026-12-16--12-45-38` | `bx6zk93a` |

The exact actual declarations, service templates and scoped sudo rules
match the previously reviewed pair. The sealed parent predicates
accepted both inert child inputs at 762 and 788 bytes and refused the
crossed declarations. All three pair comparisons passed. Fixed
withdrawal preserves the same app, helper and provider under read
mode. All 20 two-level input registrations and independent toplevel
roots passed. The lead supplies the actual live gates and operation
receipts.
[Full verified command map](gcroots/aitherdev-582bfde1.ImyUwpHP/final.command-inputs.tsv) · [Static gate](gcroots/aitherdev-582bfde1.ImyUwpHP/first-use-static.log) · [Custody](gcroots/aitherdev-582bfde1.ImyUwpHP/generation-input-roots.tsv)

The superseded `a5c6e3d7` batch completed its already-admitted schema 1
and provision-read registrations before its coordinator exited on the
hold. Its fixed stages never started. Preserve those inputs and the
earlier disabled and app outputs for comparison and recovery.
[Historical first-use map](gcroots/aitherdev-a5c6e3d7.ZNzQXNHN/held-first-use.command-inputs.tsv) · [Hold and join](gcroots/aitherdev-a5c6e3d7.ZNzQXNHN/follow-on-hold)
