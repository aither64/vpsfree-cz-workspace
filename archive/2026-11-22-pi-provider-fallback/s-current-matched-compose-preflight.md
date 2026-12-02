# Current S: matched option 1 preparation

**Exact pins committed and checked; the separately released build-only batch then realized both predicted outputs.** See the build receipt below. No machine claim, switch, retained supervisor operation, publication, or default ref change. This host line is deploy-only and does not prove configuration-master integration. No S, C, A or unrelated suites were rerun.

| Component | Base → prepared head |
| --- | --- |
| Runtime S | `3961d7285abc6c996206bc50a7cd68977086312b` → `e1a53106392fe9dd445f4cb02239226feca49dde` (independently reviewed, exact canonical SSH `refs/heads/2026-11-22-pi-provider-fallback-pi-lead-settings-current`) |
| Current site | `dbb6c4bcc711ab3718646e266a4a6379003b42df` → `f289cf2673dde7257e4597606d4d950cb6c9804f` |
| Running-host config line | `109d789f0a4ee875f8bd27a0b72ea76c38ee234a` → `72cef53179a28dcd2985dd0d18664868aec4999e` |

Private clean worktrees: `/home/aither/.cache/dev-workspace-build-candidates/2026-11-22-s-matched-compose-e1a53106.HFpTaK/{workspace,configuration}`, branch `2026-11-22-pi-provider-fallback-s-matched-compose` in each repository. Keep both until handoff is settled. Shared workspace/default and original staged worktrees/refs unchanged. Sparse workspace excludes only `work/` and `archive/`; Nix's usual sparse “dirty” warning is not tracked pin dirt. Site produced the same derivation before and after committing the exact pin changes.

The site uses the exact nested URL and `nix flake update vpsfree-dev-workspace/dev-workspace`; only nested identity changed. Config used declared-shell `confctl inputs channel set --commit dev-workspace devWorkspace e1a53106392fe9dd445f4cb02239226feca49dde`; hooks passed with width warnings on the unedited generated message. Its lock changed only the selected runtime and its transitive codex-web node (`3209aa7b…` → current `db79231a…`), whose complete new node matches the published runtime lock. Removing just those fields/nodes produces no other lock graph difference. Both select runtime NAR `sha256-xHfK6z7+VSdb9MQCjsel1pZM4NhJm8GzdkAWhEFItO0=`. `bin/check-dev-workspace-deployment --workspace-root <workspace> --configuration-root <config>` passed on the committed exact pair; `git diff --check` passed. No persisted format/migration or independent input update in these pin proposals.

| Candidate | Exact drv → predicted output | Online configured-cache `nix build --no-link --dry-run <drv>^out` |
| --- | --- | --- |
| Site default app | `/nix/store/nlmws021i4zh3y2kimgj5gdmwbwq5xrk-dev-workspace-0.2.0.drv` → `/nix/store/21i5sylqr4qzxirsy6hjy665c9b0iy5b-dev-workspace-0.2.0` | 8 derivations, 11 substitutes (1.3 MiB / 56.0 MiB unpacked); no host/kernel/bootstrap/suite |
| Exact matched host | `/nix/store/32bfdmlq86izl61zhgjcgyc9jrg7b3pw-nixos-system-aitherdev-26.05.20261121.94c3211.drv` → `/nix/store/ymi3xss4x2qqmm728i6hk47plwyvczz4-nixos-system-aitherdev-26.05.20261121.94c3211` | 11 metadata/activation and NixOS packaging derivations, 1 wrapper hook substitute (18.0 KiB unpacked); no kernel build |

At preflight both outputs were unrealized and had no candidate GC root; the subsequent batch rooted both exact outputs. Exact drv/plan/raw closure proofs are kept in the private parent directory. All evaluation segments had a sub-minute wrapper, including no-build `nix eval --no-write-lock-file --no-update-lock-file --option max-jobs 0 --option builders '' --raw '.#confctl.toplevel."m_cz_vpsfree_machines_aitherdev_0b1e0938".drvPath'`; the cold attempt made cache substitutions and hit 48 s, warm attempt succeeded. Config worktree attachment used the declared shell's Bundler/Overcommit after bounded warmup; no hook bypass.

## Effective predecessor checks

- Exact committed machine selection via `builtins.getFlake` `f.inputs.${role.input}` resolves actual root `llm-agents` `60037f203e5f2dd1f318318c93e78a9a5e42646a` and Codex 0.170.0 upstream `ibvqq1mkp407n7xv67mkr3hq0q5w1xdp-codex-0.170.0.drv`, already in active closure; stable `94c3211b0ee8ba969a3f12eb4aff8ba0f72971dd`. The full recursive evaluated diff against actual live system `k79k3l35…` shows only two confctl metadata files, consuming `/etc` and activation aggregation, and toplevel. Same realized host `/nix/store/naycl3an1c85vhzabscy8qdbr7m1am8c-codex-package-0.170.0/bin/codex`, codex-ds wrapper/config derivations, exact kernel 6.18.64, helper/entry closure, unit, drop-in and sudoers derivations remain in candidate closure. No material host drift at evaluation level; not realized or dry-activated.
- Exact candidate uses the predecessor native Codex derivation `g69s8lglksij04ladjcvpnqqmcqw2ibj-codex-package-0.165.0.drv`, output `/nix/store/2rqwqchjlv6l2nw5l491pkhvrsijn50c-codex-package-0.165.0`; live bundled native and reviewed wrapper select its absolute `/libexec/codex/bin/codex`. All 25 members of this existing closure match archived evidence. The exact S source changes neither profile-owned App Server launch nor package-relative naming resolution. No host-CLI substitution or override supplied. Candidate dependency and expected compilation pin are `db79231a4e5513bf439493efab75378bc7d84c04` (`v0.0.0-20261124011639-db79231a4e55` in derivation postPatch), identical to live profile `waw0fw7…` Go build metadata. The candidate binary is not yet compiled; repeat absolute App Server/naming and Go binary metadata verification on the realized output and after any separate activation. Pi runtime/worker/providers/models/team derivation identities also match the live app closure.

## Exact build receipt — 2026-11-24

The one guarded build-only batch ran from the private parent using `/run/current-system/sw/bin/bash "$dir/build-exact.sh"`. Fresh installed full-access `gpt-6-luna`/low thread `01a20d8e-9a27-7ec1-be01-3b17d08e835f`, tool session `42889`, joined in approximately 163 seconds; watcher CLI, batch, app and host statuses all 0, no survivors. The wrapper rechecked both clean heads, predecessor paths, exact app drv identity and both outputs' predicted store paths; fresh online dry plans had no additions (8/11 app, 11/1 host) before the build. Commands, each in its exact worktree with `fallback = false`, no remote builders and maximum two local jobs:

```sh
nix build --no-write-lock-file --no-update-lock-file --out-link "$dir/site-package" \
  --print-out-paths --print-build-logs --option fallback false \
  --option max-jobs 2 --option builders '' .#default
nix develop --no-write-lock-file --no-update-lock-file --option max-jobs 0 \
  --option builders '' --option fallback false \
  -c confctl build --yes --max-jobs 2 cz.vpsfree/machines/aitherdev
```

Host build generation `2026-11-24--13-37-56`; `nix-store --option max-jobs 0 --option builders '' --add-root "$dir/system" --indirect -r <exact realized host>` registered the private system root. Both managed indirect root registrations (`$dir/{site-package,system}`) were independently found and resolve to the exact predicted outputs in the table. Actual host progress included one additional existing shell-tool `builder.pl` derivation and wrapper hooks/locked source cache refetches; exact system drv and material artifact graph did not drift, no kernel compile. App build validated provider configuration and emitted the nonfatal PATH alias warning already seen in sandbox builds. No suite ran.

| Output | Actual NAR / bytes |
| --- | --- |
| `21i5sylqr4qzxirsy6hjy665c9b0iy5b` | `sha256-liUkN/Uy+ftIjZ59v4OyrMZJPSDPh8vqEqSx+Cy2wpg=` / 34,950,072 |
| `ymi3xss4x2qqmm728i6hk47plwyvczz4` | `sha256-Wf2hyeWq8LD3IruZ/WlQVl2Y11EOzsPxjvQDZo1yqKo=` / 201,760 |

The realized candidate host reports exact `72cef531…`/`e1a53106…` metadata and the same actual absolute CLI 0.170.0, Pi helper/entry, unit, drop-in, sudoers and cached 6.18.64 kernel paths as the live predecessor. The recursive realized host closure differs only in the toplevel, `/etc` aggregate and the two confctl metadata files (`host.realized-diff`). Both realized systems contain the exact recursive CLI, Pi helper and kernel closures. The codex-ds wrapper/config derivations are unchanged. The realized app has the same absolute original native 0.165.0 for App Server wrapper and naming, all 25 native closure members, byte-identical profile units and Pi runtime/worker/model/provider/team metadata. `go version -m` confirms compiled `codex-web v0.0.0-20261124011639-db79231a4e55`. The compiled binary carries `workflow_observation_changed`, `(*Manager).ObserveCatalogWorkflow` and `(*supervisor).sampleWorkflow` from the reviewed exact GET-only path. This is binary inclusion/provenance, not a runtime test or claim of a new supervisor in an existing generation. Both private worktrees remain clean; installed system and profile were not selected by this batch.

## Remaining gates

Lead owns acceptance, admission, the separately authorized exact batch rollout and release lineage. Retain both roots. No matched dry activation or switch has run here. Keep ordinary matched host dry activation → host switch → profile switch order under the exact claim; an unresolved lifecycle/package admission refusal is not permission to bypass. Recheck live App Server/naming identities and portal health after each authorized switch. No profile-only or config-master lineage claim. Any live Models proof on a retained generation requires separately authorized supported same-binding successor handling. Mixed old/new supervisor behavior, transition admission and same-binding adoption are not verified by this build.
