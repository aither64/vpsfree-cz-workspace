---
lifecycle: active
---

# Vinyl Cache option rename

All three reviewed feature branches are published and verified. They are
ready, awaiting merge approval. No production activation is planned.

## Phase

- [x] Scope and session identity established.
- [x] Design and compatibility investigation.
- [x] Implementation and quick checks, including the final production pin.
- [x] Independent final review of all three final ranges.
- [x] Integration verification and feature-branch publication.
- [ ] Default-branch integration, pending separate approval.

The upstream daemon transition was already merged in vpsAdmin when this work
started. The separate configuration upgrade from
`2026-12-01-vpsadminos-nixpkgs-2611` merged at `c13c4d03` during publication.
The final site branch pins the reviewed vpsAdmin source and sets the new
option directly. The extension handles both generations of vpsAdmin source.

| Work | Owner | Status |
| --- | --- | --- |
| Trace the cache integration, pins, and compatibility requirements | `architect0` | Accepted. [Design brief](design.md) records the exact inputs and release order. |
| Rename the vpsAdmin module and option, with per-option warning aliases | `implementer0` | Published reviewed `8f923cee5e55c261ec3e2f258ae17200ff9f0af4`. Native OAuth fixture and exact-head integration CI passed. |
| Adapt the development-cluster option and smoke fixture | `implementer1` | Published reviewed `17a05f25385a49b62007db87c1a0313e8f2b5613`. Exact 26.11 selected-source evaluation and locked CI passed. |
| Adapt the production proxy configuration | `implementer2` | Published reviewed `ad5a19b4133441e49711fea457c27fcd2c3ec6ff` on `c13c4d03`. Hooks, parse, format, real-lock evaluation and scoped proxy build passed. Owned generation and roots were cleaned. |
| Assemble final review evidence | `implementer3` | Accepted. The packet covers all three exact ranges, quick checks, documentation and history. |
| Review the three committed ranges | `reviewer0` | Accepted. The vpsAdmin rerun resolved both findings. The direct production option and exact pin passed final review with no findings. |
| Preserve old option priorities | `implementer0` | Implemented and checked. Five per-option aliases match base and canonical behavior for grouped, leaf and API overrides. |

Registered worktrees are under `worktrees/2026-12-12-vinyl-cache-option-rename/`
on the `2026-12-12-vinyl-cache-option-rename` branch in each project.

| Project | Initial base | Reviewed base |
| --- | --- | --- |
| `vpsadmin` | `14766f2927f775396f4b3d9de629325e5dda8e25` | Same |
| `vpsfree-dev-workspace` | `eabf68d87b6a5b966306577697df735627602094` | Same |
| `vpsfree-cz-configuration` | `520534cf45f4997c3fbc6471cbed64c62c502378` | `c13c4d0345efc887df7c59ddab43343b1ca10c33` |

## Review and verification

Configuration checkout recovery uses the pinned Nix shell and original
Overcommit post-checkout hook arguments. Native monitor operation
`8d053a5a-369a-482a-9860-cabcf6980878` passed at the configuration base above
in 55 seconds. The hook executed with Overcommit 0.76.0 in the pinned shell.
Monitor operation `e3a8df26-9101-4651-9cab-b08d0365ddfa` restored the
vpsAdmin API bundle against staged tree `97bcafc67cd1c494f59125c5a0e1f3df60beadf8`
in 39 seconds. Proxy operation `efaa2f25-047f-46a0-8231-4ad755f99f9f` stopped
on a composite runtime assertion while evaluating the unchanged 26.05 control.
The probe expected `/bin/varnishd`; the pinned stock service uses
`/sbin/varnishd`. Operation `6cdf6b10-4fdb-477e-86b4-0415fa790a64` then found
that the same stock service adds `,HTTP` to the UNIX listener argument. The
owner checked the listener parser against both pinned Nixpkgs libraries.
Operation `03d24dd1-4ad0-4654-88f4-dbd147efb4b1` passed in 60 seconds. All
five real proxy evaluations matched within their daemon generation, including
the canonical provider against the pending 26.11 configuration. Neither
earlier attempt implicated an application change.
The generic dev-workspace runtime has no affected cache module. Independent
review of the [initial committed ranges](review-packet.md) found that the
whole-prefix alias can reject a legacy leaf `mkForce` or drop sibling settings
when a legacy group has a partial `mkForce`. The independent affected-lane
review of the five per-option aliases confirmed that those definitions retain
their behavior on the exact module-check pin. No findings remain.
The amended sole vpsAdmin commit passed the ordinary hooks, targeted priority
checks and all eleven cache fixtures. The 26.11 proxy refresh with that commit
passed in 6.2 seconds (`0138cde4-4032-46ac-9baa-cf6befa63bb9`). Its complete
evaluation output matched the old canonical run except for the provider SHA.
The four comparisons with unchanged inputs remain applicable. See the
[review follow-up](review-follow-up.md).
The reviewer confirmed the 26.05 root could evaluate the module and cleared
the corrected documentation of its 26.11 support boundary. The final history
has one commit each in vpsAdmin and the extension, plus the single pin update
and frontend change in configuration. No obsolete commits, repeated streams
or migrations remain. The reviewer used retained GPT-6.2 Sol/xhigh in the
general, architecture, scope and compatibility lanes.

Exact published heads were verified over SSH. Runtime CI observations bind
[vpsAdmin 49032417844](https://github.com/vpsfreecz/vpsadmin/actions/runs/49032417844)
and [extension 49032341615](https://github.com/vpsfreecz/dev-workspace/actions/runs/49032341615),
both attempt 1. The extension workflow passed `nix flake check` and
`devcluster-check`. vpsAdmin's exact selection and artifact
`16641187933` establish native nginx, module and Vinyl coverage, including all
eleven cache cases. The final vpsAdmin qualification artifact `16643475046`
reports 24/24 selected scripts passed exactly once. Native artifact `16643326098`
and test logs `16643027836` confirm `services-up` passed, including live Vinyl
Cache, socket ownership/modes and API requests. The extension's selected-source evaluation
`4274e056-6292-459b-8de0-bc9f61cd439e` failed while forcing warnings because pure
evaluation rejected `/fixture/certs`. With source-relative fixture assets and
the same application and OS inputs, operation `69f57106-f9ea-4cb7-b94b-b847aec8a261`
evaluated the canonical Vinyl unit, dynamic owner, socket and both routes with
no rename warnings. The watcher could not deliver its report. The exact
command returned exit 0 with the successful projection in tool session `39749`.
Resolution `b59886ad-67fb-430e-8b10-d3afd14f179b` records quiescence without
changing the incomplete report. No duplicate run was needed. The disposed
selected-source fixture had no live consumers and no tracked files.
The production worktree is now based on `c13c4d03`. The first managed channel
command generated the intended `vpsadminServices` lock change but hit a
Ruby/Overcommit bundle mismatch after the base refresh. Rebuilding the pinned
bundle and retrying through confctl yielded the same lock bytes and passed the
ordinary hooks. The branch has generated pin `1a1a4af2` and frontend change
`ad5a19b4`. The only lock node changed is `vpsadminServices`, with both follows
preserved. Evaluation `c764d615-9361-49f6-bc13-327a099a8d05` passed in 6.2 seconds.
The final lock and direct option produced the same runtime and routing as the
reviewed 26.11 control. The independent reviewer accepted the final two-commit
series and confirmed the single pin stream, no obsolete commits and no
migrations. The portal has captured the new exact production comparison.
Configuration master then advanced to `a6f69dbb` with two IRC bot changes.
The reviewer verified that they do not change the proxy's inputs or behavior.
The branch was published at reviewed `ad5a19b4`, verified over SSH. Any approved
integration will reconcile the fresh target and rerun applicable quick checks.
Build forecast `cbd6d927-9a7f-4de9-a117-67894fa03822` reported sixteen local
derivations and one small fetch. Scoped build `17d0e3c9-4018-4880-9aa4-e5526e688392`
passed in 39 seconds. It created local proxy generation `2026-12-12--23-33-24`
on the `ad5a19b4` lock. The toplevel
`/nix/store/jjh0ls2qd2db8n016zsclp2lnrlk4blw-nixos-system-proxy-26.11.20261211.66c57d8`
embedded that exact clean configuration revision. The owner verified and then
removed the unused local generation and its five store roots. The worktree
keeps its pinned hook tools, and `/tmp/vinyl-cache-package-c.PcnzgbNP/` retains
276 KiB of compact receipts. No activation or temporary service was started.

## Integration boundary

The final SSH check confirmed all three published heads. vpsAdmin master has
advanced to `b8704b7c` with gem dependency updates. Its published CI proof and
the configuration's pin both bind `8f923cee`. If an approved rebase changes the
packaged API closure, verify `services-up` on that composition. The extension
master still matches its reviewed base. Configuration master at `a6f69dbb`
requires a freshness check and applicable quick checks on any approved rebase.
If the vpsAdmin pin changes as part of approved delivery, confirm the new pin
and exact proxy behavior before activation. The configuration rollout uses the
matched pin and frontend together. No merge approval has been received.
