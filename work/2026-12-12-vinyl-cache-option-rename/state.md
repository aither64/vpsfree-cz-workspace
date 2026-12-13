---
lifecycle: complete
---

# Vinyl Cache option rename

All three approved `master` integrations and their checks are complete. All
temporary merge checkouts were removed and all repository claims released.
No production activation was performed.

## Phase

- [x] Scope and session identity established.
- [x] Design and compatibility investigation.
- [x] Implementation and quick checks, including the final production pin.
- [x] Independent final review of all three final ranges.
- [x] Integration verification and feature-branch publication.
- [x] Default-branch integration approved and verified over SSH.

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
matched pin and frontend together.

## Merge approval

At 08:24:41 UTC on 2026-12-13 the user replied “okay, merge it” to the handoff
listing the three published branches awaiting merge approval. This approves
integrating the Vinyl Cache changes into `master` in `vpsadmin`,
`vpsfree-dev-workspace`, and `vpsfree-cz-configuration`. The approval covers
the named branches in that handoff and patch-equivalent target refreshes.
It does not cover activation.

Preparation owners are `implementer0` for vpsAdmin, `implementer1` for the
extension, and `implementer2` for configuration. Preserve the reviewed
production pin to exact published `8f923cee` and its remote feature ref. The
vpsAdmin merge will also incorporate the newer target's packaged-gem update,
so its rebased package closure needs separate `services-up` coverage. The
production configuration rebase carries the reviewed pin and frontend patch
together over the unrelated IRC bot changes.

The extension fast-forwarded from `eabf68d8` to
`17a05f25385a49b62007db87c1a0313e8f2b5613`. The lead verified the new remote
`master` over SSH and released claim `089e7128-43b0-4009-88a5-ff56703017e5`.
It is the same commit that passed the feature CI and selected-source check.
The detached merge checkout was removed after the claim was released.

| Repository | Fresh target | Prepared head | Verification |
| --- | --- | --- | --- |
| `vpsadmin` | `b8704b7c8422a63feb125cbb6ee0091e0565cef8` | `676df07da0607588a5b3251b277daeb7b136d714` | Exact range diff matches the reviewed patch. All eleven cache cases and selector checks passed. [Exact-head CI](https://github.com/vpsfreecz/vpsadmin/actions/runs/49087754830) passed. Integrated and verified via SSH. |
| `vpsfree-cz-configuration` | `a6f69dbb05da500f6d640c82ecfd922abc15cbd3` | `c934b172a23cfd42892283a00a9184cc07ea7eb5` | Both patches and the lock byte-match the reviewed changes. Final-lock proxy projection matched apart from the source path. Integrated and locally verified via SSH. |

Retained `reviewer0` (GPT-6.2 Sol/xhigh) independently checked both rebases
without findings. The feature ranges are byte-equivalent to the previously
reviewed complete changes. No obsolete history, repeated pin streams or
migrations. The prior scoped build remains attributed to `ad5a19b4`. The
rebased C actual-lock projection proves the same runtime and routing and its
toplevel can differ in revision metadata. The configuration role
has no daily auto-update. A future ordinary `confctl inputs channel set` can
align the vpsAdmin pin to an approved master revision. A `--forward-only`
step from its exact retained feature pin would reject the differing ancestry.

Configuration `master` fast-forwarded to `c934b172a23cfd42892283a00a9184cc07ea7eb5`.
The lead verified the exact SSH ref and released repository claim
`41af9a19-3bd3-44c9-9822-09f991dfad81`. A pre-claim command from the project
Nix shell hit an incompatible native Ruby extension through `GEM_HOME`. Running
coordination from the workspace with project Ruby and Bundler environment
variables removed fixed it. Git merge and push ran with the pinned shell and
ordinary hooks. The production pin still resolves to exact published `8f923cee`.
The detached configuration checkout and its transient hook setup were removed
after release. Compact projection and rebase receipts remain in the evaluation
scratch directory. No build generation or store roots remain.

The candidate vpsAdmin SHA was published to
`refs/heads/2026-12-12-vinyl-cache-option-rename-integration`. The original ref
still resolves to the production pin. Runtime observation
`3471e574-f573-4d7a-8da5-8a370a324502` binds workflow `228803702`, run
`49087754830` attempt `1`, and exact candidate `676df07d`.
Selection artifact `16664324110` binds the compatible ancestor `14766f29` and
the exact candidate. The selected 24 scripts include `services-up` and three
node VM cases exercising the updated bundles. The prerequisite job passed
all four local checks. The native HTTP, nginx and Vinyl fixture used the same
derivation and inputs as the first verified branch. The native integration
job `150997554315` and qualification job `151002923914` passed. Final artifact
`16665248440` records 24/24 selected scripts passing exactly once. Native
artifact `16665887256` and test logs `16665429110` bind the evaluated inputs to
`services-up` and the three selected node VM cases. All 34 `services-up`
examples passed, including live Vinyl Cache, UNIX socket permissions and API
requests.

All three CI jobs on the rebased vpsAdmin candidate succeeded, including the
native runner and final qualification. The lead fast-forwarded and verified
vpsAdmin `master` at `676df07da0607588a5b3251b277daeb7b136d714`, then released
claim `610db180-233f-4433-9815-7dfb93655970`. Final fresh SSH fetches showed each
registered feature head equal to its remote `master`. All three repository
claims are released and there are no machine reservations. The clean detached
vpsAdmin target was removed. Its original remote feature ref still resolves
to `8f923cee` and the integrated configuration lock still pins that revision.
