# Patch-equivalent staging refresh — December 26, 2026

Lead assignment :1053, private preparation only. Architect0 aligned on no feature edit (:1059); separate impact and CI-evidence decisions remain theirs and the lead's.

| Item | Exact identity |
| --- | --- |
| Previously delivered base | `6c87b23e626f628fcd80152fd2efc2657c633879` |
| Previously delivered tip (still registered, clean) | `2a03bce78be743a8d2bf062d4290e427600c30be` |
| Prior tip tree | `e046af15c7fbace2331f948384508a115eb4cc95` |
| New staging base (lead's 14:36 UTC readback; verified against local remote-tracking ref) | `2580cf4d53fb049d5f4fef1939f67388791e7894` |
| New base tree | `5b22f8355a98867d65bae8d3613b8142b02376fb` |
| Refreshed tip (private detached `os/`) | `76d089d7ccaec00e426ecf9d9a2443e73bfe3704` |
| Refreshed tip tree | `013ecac4e9d9f1cb7eb36fe4d25ddfd630e1c45a` |

## Replay and transfer evidence

Base advancement is one upstream commit `os: update packaged gem dependencies`: only `Gemfile.lock` and `gemset.nix` for `osctl`, `osctl-env-exec`, `osctl-exporter`, `osctl-oomd` (+12/-12, eight paths). No overlap with paths in **any** of the nine feature commits (`overlap.txt` empty). The prior→refreshed candidate-tree patch is byte-identical to old→new staging (`base-delta.patch` and `candidate-tree-delta.patch`, both SHA-256 `bd7b2bd7c0ddcf2d9d5af58e21d9d123c75584e55c9f575e3158f147bef605cc`). This shows exact inherited source changes, not guest-runtime equivalence: packaged osctl is used by guests/loadavg, and the new gem update cannot account for earlier failures on the old SHA.

Replayed in the private `os/` clone, detached from exact new base. For **each** commit: `git cherry-pick --no-commit`, compare the staged full-index binary patch byte-for-byte before committing, normal `git commit --cleanup=verbatim -C <prior>` with privately installed/signed Overcommit, then compare the committed full-index patch, full message and author name/email/date byte-for-byte. No conflict, manual resolution, content edit, skip, merge, or fixup. `git range-diff` reports nine `=` matches. Full new-base→refreshed patch (9 commits, 55 paths, +1758/-275) is byte-identical to the previous corrected full-range patch, SHA-256 `872f7276b3b6b05fb0a65cc6d317b814d32515d5b86d9eb83552672ebefe7715`. `history-and-paths.txt`, `history-full.txt`, `paths.txt`, `diffstat.txt`, `range-diff.txt`, `commit-map.tsv`, `per-commit/`, `replay.log` and `history-and-bundle.log` carry exact evidence.

| Order | Prior → refreshed | Purpose |
| --- | --- | --- |
| 1 | `e33c6c5b` → `3651947c` | .122.1 livepatch payload/batch and affected coverage |
| 2 | `cc33c14c` → `9c654940` | .113.8 v3 livepatch, consumer/CI and exact release fixture |
| 3 | `557197c8` → `a23365a0` | .120.2 v3 livepatch, consumer/CI, exact ordinary and inherited dedicated release fixture |
| 4 | `b496d448` → `95f89637` | Optional Git-backed tarball recipe and build checks |
| 5 | `2ea88d45` → `577a4233` | Sole .123 source pin and folded catalog/entry guard |
| 6 | `d588e2d6` → `b6a848df` | Source, cache and update/recovery docs and update-kernel skill |
| 7 | `9f385774` → `bc063a80` | Generic `whenKernel` runner/renderer and docs |
| 8 | `04f9111a` → `c034912d` | Separate loadavg adoption, removing superseded .49 wrapper |
| 9 | `2a03bce7` → `76d089d7` | Uncapped affected-ordinary scheduling and row-scoped state |

The prior corrected tip is retained by private `refs/backup/2026-12-26-pre-staging-refresh-2a03bce7` in `os/`, and remains registered; prior corrected packet `../corrected-delivery.a8F29cfr/HANDOFF.md` and prior bundle/receipts are untouched. Existing registered S and R4 backups were verified at `2ffd0ee3fcf0b6b2487c2f012315cef19cbe7422` and `9133eee31c980215d75ea66e51bf74e8d6942ac2`. Shared OS and Linux refs and registered OS attachment/clean status were identical in `shared.before`, `shared.after` and `shared.final`. No registered checkout/index/ref writes, no shared config/hooks changes, no remote access or mutation; no comparison capture. New Git objects isolated in the private clone (reads existing canonical objects through a local alternate).

**Bundle for an explicitly authorized transfer:** `refreshed.bundle` SHA-256 `be7f6e46fc1169693429208e0a0c3d9d158cafaf4d87e069ff12a8010fbafecf`, exact refreshed tip advertised as `HEAD`, with new staging `2580cf4d…` prerequisite. `git bundle verify` passed against the local canonical object store. A separate empty private bare proof repo using only canonical pre-existing objects did not have the refreshed commit before import; `git bundle unbundle` recovered exact tree, nine-parent ancestry and full patch (`bundle-import.log`). Transfer exact objects, not a reconstruction; no transfer until released.

## History, docs and verification

- **History and migration dispositions:** No new or superseded feature update-stream commits. No feature root `flake.lock`/`Gemfile.lock` updates; package lock/gemset changes are inherited from the single staging commit, not part of the feature patch. One .123 catalog pin, distinct generic recipe introduction, distinct three maintained numbered livepatch lineages, .113/.120 release-fixture v3 folded into the exact introducing patches. Preserve generic/adoption split and final uncapped scheduling; obsolete source v3/W/S, native-only/remove-only, combined, capped/intermediate and stale v2 variants remain excluded from series. No migrations in intermediate or final paths and no rewrite of released/external migration lineage. Compare previous exact range and independent review under applicable policy; this packet proves patch equivalence but is not a review-reuse decision or integration certificate.
- **Hooks:** all nine normal pre-commit and commit-msg hook runs passed. KernelEntryCorrectness 9, Nixfmt 7, RuboCop 1; `hook-logs/` keyed by prior commit. The generic recipe's unchanged commit message produced its already recorded `TextWidth` warning (lines 3–5 over 72 chars); kept byte-identical per scope, no bypass or new warning from an edit. Per-commit staged diff checks and full-range `git diff --check` passed.
- **Strict docs:** retained MkDocs 1.6.1 executable ran `build --strict --site-dir <packet>/site` from exact private refreshed checkout; passed (1.51 s; the same three baseline unlisted-page INFO entries). No documentation delta between candidates. Source/cache/recovery skill and docs, batch docs/nav including v3 clarifications, generic selection/adoption and ordinary scheduling/retention docs remain in full review scope (`strict-docs.log`).
- **Fresh non-Nix checks:** offline `python3 tools/kernel-entry-check.py check --as-of 2026-12-26 --base 2580cf4d53fb049d5f4fef1939f67388791e7894 --tree 76d089d7ccaec00e426ecf9d9a2443e73bfe3704`; `bash -n` on validator, four changed action scripts and closure test; `ruby -c` on runner list and spec; workflow `actionlint -color=false -shellcheck='' -pyflakes='' .github/workflows/livepatch.yml`; all passed. Four changed **inherited** `Gemfile.lock`s parsed using Bundler's offline `LockfileParser` with nonempty spec and dependency inventories (19/2, 21/1, 26/1, 21/1 respectively for osctl, env-exec, exporter, oomd). Parsing does not establish gem availability, regenerated gemset equivalence, or closure/runtime behavior. `non-nix-quick.log` contains commands and results. Whole-range manual task-reference scan (all nine bodies and added hunk lines) passed (`task-refs-manual.log`; prior host package lacks `check-task-refs`).
- **Not rerun or relabeled:** earlier source-identical runner/scheduling, 13 kernel-entry checker tests and 133 actual-predicate metadata checks remain their prior scoped receipts (see corrected packet). No Nix commands/evaluations/builds, fresh RSpec, guest workloads/VMs, CI or remote commands. Hooks invoke retained formatter/ruby/Python binaries only. Earlier exact `2a03bce7` CI, producer, capture, compatibility and runtime evidence remains at that SHA; any reuse must be scoped independently, especially with packaged osctl changing. No inference of pass for old native failure or rebased candidate. Architect0 owns impact and evidence applicability; implementer3/4 and lead own CI evidence and native diagnosis per current state. Lead owns acceptance, further checks, any registered transfer/remote publication, and integration after verification; repeat CI and merge are not authorized by this private refresh.
