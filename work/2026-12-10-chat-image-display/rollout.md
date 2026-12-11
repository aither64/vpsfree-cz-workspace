# Aitherdev chat-image rollout

## Current checkpoint

Feature is deployed and accepted on aitherdev through the user-profile
application. Lead switch 70996 exited 0 and selected
`/nix/store/s127w4k6k3mdfcfhjvy28x1jdlzmviyh-dev-workspace-0.2.0`.
Both system paths remain on the preceding vgg27nhz system; the host-output
provenance-only difference did not require a NixOS activation. Native process
and ELF are unchanged. Installed authenticated browser asset hashes match the
reviewed runtime; live interaction was unavailable because this session's loaded
chat contains no image. Existing local Chromium/Firefox results remain the
interaction evidence within their proven scope.

All three feature branches are published and clean at the exact heads below.
Machine claim `5128a2c3-b7d5-4e16-a3bf-af85d9d215f7` is authoritatively **held**
for the exact configured aitherdev mapping and ffbe893b source. No integration
approval exists, so deployed lineage remains unmerged and the machine stays held.
Lead owns final tracking/handoff and any later approved integration/release.
No source, test, service or session lifecycle action remains in this preparation
package; necessary recovery/source/output roots and confctl metadata are retained.

## Exact source and history

| Repository / canonical SSH origin | Base | Final head | Changed files |
| --- | --- | --- | --- |
| dev-workspace / `git@github.com:aither64/dev-workspace.git` | `eee5aab473ed08c86a7e6e27d9556b85da5ca816` | `c360567db432eb33fc7633094ec1f0e0489f7039` | Previously accepted image UI and tests; unchanged in B |
| configuration / `git@github.com:vpsfreecz/vpsfree-cz-configuration.git` | `8fa3f4eadb87be5a6a011d2ac14fb002b7ee991d` | `ffbe893b6e74537d265bb646ad036d567259d6a0` | `flake.lock` |
| workspace / `git@github.com:aither64/vpsfree-cz-workspace.git` | `243ad7910b6276bd56775b4ab130923b9cea75ba` | `14f4f711873d7e53aad4491ba35b6f3b3a9d3c82` | `flake.nix`, `flake.lock` |

All use branch `2026-12-10-chat-image-display` in their corresponding own
`worktrees/2026-12-10-chat-image-display/` directories. Configuration and
workspace each have one logical pin commit, with no superseded pin stream or
transitional compatibility path. Configuration's confctl-generated history and
message are preserved. No migrations. Runtime's prior review/CI provenance is
in [review.md](review.md) and [review-final.md](review-final.md).

Configuration command (completed with required hooks):

```sh
nix develop --command confctl inputs channel set --commit dev-workspace devWorkspace c360567db432eb33fc7633094ec1f0e0489f7039
```

Workspace changes only the direct nested runtime URL and generated the lock with
`nix flake update vpsfree-dev-workspace/dev-workspace`. No top-level runtime,
extension update, native/package upgrade or peer composition was added.

## Complete input graph binding

The complete graphs are the committed flake locks at the exact heads above;
these include all node identities and follows edges, rather than only direct
inputs. Local lock blob IDs and complete-byte SHA-256 bind the review/build input:

| Graph | Nodes | Git blob | SHA-256 of flake.lock |
| --- | --- | --- | --- |
| configuration | 69 | `f5b1f22945b9000b1740b63f3ca6f15c861d4ba1` | `b8c0042c8d7ebdf4a1d7c3bea694e395b1ea916672620118cf2471895194dfe9` |
| workspace | 37 | `331f6a64c4c83a616949abe7114fc1883b1fc0ec` | `876b9e35ceeb231d57acc28aa60d6a4ceb28bbee6a2123db16e0c272bac530c9` |

A semantic comparison against each exact base passed: same root/version/node
set; only `devWorkspace` (configuration) or `dev-workspace` (workspace) differs;
that node's input edges are unchanged; every other node, original specification,
locked identity, sibling and follows path is byte-equivalent after JSON parsing.
Only runtime locked revision/hash/time changed, plus workspace's exact original
revision. Both paths select `github:aither64/dev-workspace/c360567d`, NAR hash
`sha256-9hyReePmIn1UOVfqUaFV+Pio79t9aSIw+DXCdDCnLqA=`.

Extension remains `39470c642bace7a09d25194aea30100575c5efe2`, NAR hash
`sha256-UIx+27RBpsrPky38nNG0GKTGvppCGqvkks8kauD9i5E=`.
Matching runtime children in both graphs remain:

| Input | Exact revision | NAR hash |
| --- | --- | --- |
| codex-web | `d69f424f00757c503f34ec54aab0aa118ec137e4` | `sha256-FGuwIQFEnENz7GPfCE9k65zEO07ZzDLm/ZTg53FENaQ=` |
| llm-agents | `08b7e31f36a9e1edbbe03075e53bf384193cb41d` | `sha256-GdbvJgIiMohnFfsPAjgdZemY50qJgypTSupd6pDVfns=` |
| nixpkgs | `a5cc6f2c37bf518436dc8d1c288ccd0c43c2f4c4` | `sha256-r2f1oUwixlgq9zOdYLqJLfS/lWBT60/IITjhTKI59JU=` |
| Pi | `a22b888a58fe55b668cc45b80749ec88d4eb4ddc` | `sha256-sFr1lLsswQcmC8h19U+1WbxuzGFqV4t2jPA0ZJy9lG4=` |

The independent configuration llm-agents input stays at `9e137fb...`; it is not
the runtime's dependency and was not updated. Site models/providers/coordination,
legacy identity bridge and launch/native policy source are unchanged.

## Quick checks and hook recovery

- Lead-owned native setup monitor `a78d36b025c74c05b8c5ed15c48d8b63`
  passed, exit 0, 65s. Its exact Nix-shell `bundle check` and replayed required
  post-checkout hook completed; tool session 51375 ended/all work joined.
  The initial add had created the clean worktree before ambient Bundler failed.
  Registered bases were preserved; no recreate, wipe or hook bypass occurred.
- Configuration pin pre-commit Nixfmt passed; commit-msg hooks passed with the
  generated changelog's existing TextWidth warning. Generated message is retained.
- Semantic graph assertions above and both `git diff --check` checks passed.
- `bin/check-dev-workspace-deployment --workspace-root WORKSPACE --configuration-root CONFIGURATION`
  ran through the configuration Nix shell and passed for
  `vpsfree-cz.workspace.aitherdev.int.vpsfree.cz` at exact c360 runtime.
- Workspace `nixfmt --check flake.nix` reports pre-existing wrapping of the
  provider-fallback-composition runCommand at base lines 85–98. Formatting the
  base and final to temporary files proved their normalized difference is only
  the intended runtime URL. Lead accepted preserving the unrelated block.
  No formatting debt was introduced by this patch. Workspace declares no hooks.

No product documentation update is useful for these routine pins. Enduring
composition/forward-recovery rules remain in workspace deployment guidance and
configuration's Pi runtime operations page; exact rollout evidence belongs here.

## Pre-state and protection plan

Architect's live-source proof: selected profile generation 361 resolves to
`/nix/store/hr9namcc40d0kjqf0mrgdwldqxgdrn9x-dev-workspace-0.2.0`, derivation
`/nix/store/qbvdqmizvw2krwdpmqb6i5f7lwgckl1y-dev-workspace-0.2.0.drv`.
Runtime source `/nix/store/3kzfsmxa2pih57m24in2zx91gspwqa1g-source` matches
all 1,219 tracked files of eee5aab4; composed workspace source is
`/nix/store/50dcxipi0vwxb4a7m628nhgaq1hcznr8-source`. c360 descends from it and
has no flake/Nix/libexec changes. No runtime refresh is needed.

Lead pre-state: live system and system profile both resolve to
`/nix/store/vgg27nhz4276gm838jr9qfnbgs1f314q-nixos-system-aitherdev-26.05.20261204.64ac961`.
Active user services: Codex PID 2771111, start 2026-12-10 12:27:48 CET;
portal PID 2508766, start 19:14:02 CET; router PID 2508390, start 19:13:55 CET.
Workspace native selection is
`/nix/store/bw7sgyqydxn8694d5w1xxn89dj7ag7qs-codex-package-0.174.0/bin/codex`;
system native selection is
`/nix/store/xn8ymkwyjcvr2cw3f9fjl148aandma6h-codex-package-0.174.0/bin/codex`.
Lead refreshes these immediately before activation; version strings do not
replace exact closure/process/launch proof.

After review, use unique local roots below
`work/2026-12-10-chat-image-display/gcroots/package-b-1/` for the preceding
application, preceding system and candidate application. This root area was
verified Git-ignored; roots will remain untracked. Build with out-link, then
verify each exact resolved output and `nix-store --query --roots`. Confctl owns
its rooted local generation; record and verify its actual output/root metadata
after the build. Retain the old/new closures through activation, verification
and forward-recovery needs. Application recovery is forward-only; never select
an old profile merely because a root is retained.

## Proposed post-review build batch

No build has started. Lead monitor owns one conventional sequential batch:

1. Verify/retain preceding application+system roots with
   `nix-store --realise --add-root ABSOLUTE_ROOT EXACT_OUTPUT`.
2. From own workspace worktree, run
   `nix build --out-link /home/aither/workspace/ai/vpsfree.cz/work/2026-12-10-chat-image-display/gcroots/package-b-1/application .#default`.
3. From own configuration worktree, run
   `nix develop --command confctl build --yes cz.vpsfree/machines/aitherdev`;
   then `nix develop --command confctl generation ls --local cz.vpsfree/machines/aitherdev`.
4. Return exact derivations/outputs, resolved roots and confctl generation/source
   metadata. Compare candidate system with the recorded live system and compare
   native/host contracts. Expected minutes; no VM or inference test is needed.
   Escalate an unexpected local kernel build under normal workspace policy.

If the system output is identical, record application-only activation and keep
both reproducible pins. If it differs, explain the exact difference before lead
chooses any system action. No unrelated upgrade/reboot/maintenance is authorized.
Exact completed output paths and source graphs will be appended after this batch.

## Lead activation and installed verification procedure

After review/build/copy preparation, lead acquires only the configured physical
machine with schema 2: repository `vpsfree-cz-configuration`, selector
`cz.vpsfree/machines/aitherdev`, adapter `confctl`. Expected identity:
`machine:github.com/vpsfreecz/vpsfree-cz-configuration:cz.vpsfree/machines/aitherdev`.
Lead checks the exact held claim/mapping for this committed batch. No merge claim.

If system activation is necessary and accepted, lead uses the exact built
confctl generation for dry activation then no-reboot switch with ordinary
configured auto-rollback. Verify both live and system-profile paths. For an
identical system output, skip this system action.

Application activation is the stable command, run only by lead with exact
`DEV_SESSION_SLUG`, `DEV_SESSION_WORKSPACE` and `DEV_WORKSPACE_CLAIM_ID`:
`workspace-host switch --source /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-10-chat-image-display/workspace`.
Normal native/launch/schema gates remain enabled. Refusal returns the concrete
gap; do not interrupt active threads, change providers or use lifecycle helpers.
Retry the same supported switch for an unfinished forward target.

After switch, lead checks selected package identity, portal/router health,
unchanged Codex PID/start/native launch identity, and conversation continuity.
Using existing private browser authentication without exposing it in artifacts,
reload this session and verify its versioned assets (`app.js?v=104`,
`style.css?v=38`) match the candidate package bytes. Use the existing synthetic
image browser fixture on real shipped assets as retained predeployment evidence;
for installed acceptance inspect an existing authorized image message or an
explicitly authorized synthetic verification entry at desktop and narrow width:
image stays in chat, expands by click/keyboard, Escape/close returns focus,
Download retains original bytes and Open original loads its existing URL.
Do not send model work or add files merely to create a fixture without scope.
Keep browser auth headers/cookies/storage out of output; capture only geometry,
asset hashes and action results. Lead owns any authenticated live driver.

Deployment does not merge any branch. Retain deployed machine ownership until
verified effects and complete deployed lineage are integrated into separately
approved remote defaults. Fresh remote ancestry/exact-claim evidence precedes
release. No session closure follows from deployment, release or this handoff.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-10-chat-image-display/

## Executable build batch and stop condition

The exact prepared argv is:

```json
["bash", "/home/aither/workspace/ai/vpsfree.cz/work/2026-12-10-chat-image-display/build-package-b.sh"]
```

Cwd: `/home/aither/workspace/ai/vpsfree.cz/work/2026-12-10-chat-image-display`.
The script is ignored/untracked and passed `bash -n`; it has not been executed.
It uses the preceding root/app/confctl sequence and captures the actual current
confctl generation reliably in `build-package-b-result.json`. Pinned confctl
help confirms `--yes` is a build-command option; the exact invocation is
`nix develop --command confctl build --yes cz.vpsfree/machines/aitherdev`.
Pinned confctl source confirms its generated `current` link and `generation.json`
metadata layout; root evidence is queried from Nix, not inferred from symlinks.

Expected cost: 5–15 minutes, potentially less through substitution. Stop on the
first failed command, source/live-prestate mismatch or native/runtime-contract
difference. Preserve partial outputs/roots for owner diagnosis before any retry.
An unexpected local kernel build is an escalation under the normal workspace
rule. No arbitrary quiet-build timeout, extra suite, copy or activation is added.
The script records host-output equality without deciding activation.

## Bounded authenticated-page acceptance

No additional live-verification harness is needed. Lead uses its existing
Playwright authenticated page and the installed candidate, without reading,
printing or exporting credentials, cookies or storage. A fresh page reload is
necessary to select the new asset cache identities. In that page, obtain only
same-origin status and SHA-256 values:

```js
await page.reload();
const assets = await page.evaluate(async () => {
  const result = {};
  for (const path of ["/static/app.js?v=104", "/static/style.css?v=38"]) {
    const response = await fetch(path, {cache: "reload"});
    if (!response.ok) throw new Error("Asset read failed: " + response.status);
    const digest = new Uint8Array(await crypto.subtle.digest("SHA-256", await response.arrayBuffer()));
    result[path] = [...digest].map(value => value.toString(16).padStart(2, "0")).join("");
  }
  return result;
});
```

Compare these hashes with the built runtime source's
`portal/internal/web/static/{app.js,style.css}` (whose exact source is recorded
by the build batch). This establishes installed asset identity with the already
passing Chromium/Firefox image scenario, without replaying its full suite.
Check the selected profile and portal/router health separately as above.

For one existing loaded same-origin Markdown image, use the existing page's
`.message-image-trigger` and `#chat-image-dialog` locators: record preview bounds
at desktop and 375px, click expansion, inspect viewport bounds, close/Escape and
focus return. Use its dialog Download/Open original controls and compare the
saved download SHA-256 with a same-origin browser `fetch` digest of the image.
Only emit hashes/geometry/action outcomes, never transcript or auth data.
If no suitable message exists, report that narrow usability gap; do not send a
model request, upload a fixture or create a synthetic live conversation. The
passing local shipped-asset scenario remains the exact interaction evidence;
matching installed asset bytes proves which implementation is served.

## Publication and authenticated browser invocation

Independent composition review passed all four lanes with no findings at the
exact committed B heads. Fresh fetches found both defaults unchanged. Both
feature branches were published normally over canonical SSH and fresh
`ls-remote` proved configuration feature `ffbe893b6e74537d265bb646ad036d567259d6a0`
with master `8fa3f4eadb87be5a6a011d2ac14fb002b7ee991d`, and workspace feature
`14f4f711873d7e53aad4491ba35b6f3b3a9d3c82` with master
`243ad7910b6276bd56775b4ab130923b9cea75ba`. Both worktrees remain clean.
Exact-head GitHub Actions queries returned no runs for either pin repository.

Lead launched build batch once as monitor `d5d1598421de4e1086d6723fe4ec508d`;
owner does not duplicate or inspect its ongoing logs. No source changes during
that build.

Runtime host guidance identifies `/var/lib/dev-workspaces/password/password`,
root:workspace-portal-owner 0640; configuration explicitly sets auth user `aither`.
Existing workspace notes explain refreshing the already-configured owner group
with `sg` for old service environments. No credential content was read during
preparation. The following lead-only invocation reads the credential locally
inside Node, passes it only as Playwright's origin-scoped HTTP authentication,
and never prints it or writes browser storage. The existing pinned Playwright
package supplies matching Node/Chromium; no connected browser tool is available.

```sh
sg workspace-portal-owner -c 'nix develop --impure --expr '\''let f = builtins.getFlake "/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-10-chat-image-display/dev-workspace"; p = import f.inputs.nixpkgs { system = "x86_64-linux"; }; in p.mkShell { inputsFrom = [ f.devShells.x86_64-linux.default ]; packages = [ p.playwright-test p.playwright-driver.browsers ]; NODE_PATH = "${p.playwright-test}/lib/node_modules"; PLAYWRIGHT_BROWSERS_PATH = "${p.playwright-driver.browsers}"; PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS = "true"; }'\'' --command node /home/aither/workspace/ai/vpsfree.cz/work/2026-12-10-chat-image-display/verify-installed-images.cjs'
```

Run only after lead activation acceptance, canonical cwd the session directory.
The ignored/untracked script is a single direct Chromium acceptance, not a
server/test harness. It blocks non-GET/HEAD page requests, loads this existing
session, compares served versioned asset hashes with the exact c360 sources,
and uses one existing loaded same-origin image if present. It checks desktop
and narrow geometry, dialog/focus, download hash and raw tab. If none is
available, it reports that narrow usability gap without adding data or model
work. Expected 30–90s; exit on first check failure and report a safe generic
failure without credential/transcript details. Lead owns its actual launch.

## Build result and host difference diagnosis

Lead native monitor `d5d1598421de4e1086d6723fe4ec508d` passed the exact build
script once, exit 0, elapsed 230s. Tool session 70375 ended; all work joined.
The conventional build receipt is `build-package-b-result.json`; full application
derivation graph is `application-derivation.json` (ignored local artifacts).
The receipt was reconciled with Nix's versioned `derivations` JSON envelope,
without rerunning a build, so its application source/input graph is populated.

- Application output:
  `/nix/store/s127w4k6k3mdfcfhjvy28x1jdlzmviyh-dev-workspace-0.2.0`
- Application derivation:
  `/nix/store/5xz6qspghp2j38ls674nwjdlnjj0rh68-dev-workspace-0.2.0.drv`
- Exact application runtime source:
  `/nix/store/l85wnwf8ky038ykq8vj2cfwz8n7d21s3-source`
- Candidate system:
  `/nix/store/zg4bcl4j6k1plm5g9bvhc237mfi06zr2-nixos-system-aitherdev-26.05.20261204.64ac961`
- System derivation:
  `/nix/store/2bj5i5xrnk3c9bkiiac9aa6rf6rgvs90-nixos-system-aitherdev-26.05.20261204.64ac961.drv`
- Confctl generation: `2026-12-11--09-48-35` in the exact configuration
  worktree's `.confctl/generations/cz.vpsfree:machines:aitherdev/`.
- Auto-rollback closure:
  `/nix/store/qd7nrf1yx0j8b4xgkw395bd8djrdbg61-auto-rollback.rb`.

The runtime native ELF bytes and full runtime-contract JSON match the previous
application exactly. Required old-app/old-system/candidate-app roots are
registered under `gcroots/package-b-1/{previous-application,previous-system,application}`.
Confctl's exact generation `toplevel` and `auto_rollback` symlinks are confirmed
registered GC roots, with complete effective input metadata in its generation
receipt. Preserve these while activation and forward recovery are consumers.

Candidate system output differs from live, but bounded diagnosis establishes
only confctl provenance changed:

- All top-level links and files except five generated activation/boot scripts and
  the `/etc` link are identical (non-following recursive tree comparison).
- The complete `/etc` tree differs only in `confctl/configuration-info.json` and
  `confctl/inputs-info.json`. Units, drop-ins, service scripts, native selection,
  host configuration and package links are identical.
- Configuration metadata revision changes from
  `b9ae7ab7151975d3853e0c7c11704d9824a85a9b` to
  `ffbe893b6e74537d265bb646ad036d567259d6a0`.
- Input metadata changes only devWorkspace revision label/time/shortRev from
  `853fac36eb80e73957feb787ef61790d45e4c637` to
  `c360567db432eb33fc7633094ec1f0e0489f7039`.
- The five generated files (`activate`, `bin/switch-to-configuration`,
  `boot.json`, `dry-activate`, `prepare-root`) are byte-identical after replacing
  only their own system and `/etc` output paths with placeholders.
- `nix store diff-closures OLD_SYSTEM CANDIDATE_SYSTEM` emits no package-version
  differences. Exact tree comparison above supplies the stronger behavior proof.

Recommended shortest deployment: **application-profile-only activation**.
Keep the reviewed configuration pin for reproducible agreement; skip system
copy/dry-activate/switch because it would update provenance only and supplies no
feature prerequisite. This consciously explains the unequal host-output gate;
lead accepts the recommendation before activation. No native daemon restart,
NixOS switch, reboot, package rebuild or unrelated upgrade is necessary.
The previous and candidate system roots stay retained until lead settles the
rollout/recovery consumer; the observed live/system-profile paths are unchanged.

## Lead activation (in progress)

Accepted provenance-only host difference after inspecting metadata delta and
owner exact tree normalization; architect confirms minimal app-only path under
existing brief. No NixOS activation. Machine claim
5128a2c3-b7d5-4e16-a3bf-af85d9d215f7 held, owner
 d3600a93-0f21-4da6-95c1-699e9ebb91b8; exact typed verify-machine passed for
configuration ffbe893b and identifier
machine:github.com/vpsfreecz/vpsfree-cz-configuration:cz.vpsfree/machines/aitherdev.
No merge claim. Fresh prestate remains hr9 profile/vgg live+system profile and
native PID2771111/start2026-12-10T12:27:48CET. Workspace head14f4f711 clean.

Lead launched ordinary `workspace-host switch --source` own workspace worktree
with exact DEV_SESSION_SLUG/DEV_SESSION_WORKSPACE and DEV_WORKSPACE_CLAIM_ID.
Command session70996 is active; result not yet known. Keep original invocation,
roots and claim until effects reconciled. No lifecycle/maintenance/native stop.

Lead switch session70996 exited0: selected workspace package s127w4k6k3mdfcfhjvy28x1jdlzmviyh.
Fresh status confirms portal activePID2377495/start2026-12-11T09:58:00CET;
router activePID2377001/start09:57:52CET. Codex remains activePID2771111,
start2026-12-10T12:27:48CET, exact executable
/nix/store/bw7sgyqydxn8694d5w1xxn89dj7ag7qs-codex-package-0.174.0/libexec/codex/bin/codex.
Both system paths remain vgg27nhz. Native protocol/semantic contract probes
passed during ordinary switch. All switch effects joined; no recovery retry.
Exact claim reread remains held. Installed live browser verification launched
by lead as prepared scoped-auth sg/Nix/Playwright driver, command50975 pending.
Credential remains process-local, no output/storage artifact.


## Deployed result and verification limits

Lead ordinary switch command 70996 exited 0. Selected application is exact s127
output above. Portal is active at PID 2377495, start 2026-12-11 09:58:00 CET;
router PID 2377001, start 09:57:52 CET. Native PID 2771111/start
2026-12-10 12:27:48 CET and the exact bw7 native ELF remain unchanged. Live system
and system profile both remain on vgg27nhz; no system activation or reboot took
place. No claims/activation were performed by implementer0.

Lead scoped-auth Chromium command 50975 exited 0. Served asset SHA-256 values:

| Asset | SHA-256 |
| --- | --- |
| app.js?v=104 | `db2b715291c5e92870f155166d8e03683e15227ace303472bc67cd371f024d18` |
| style.css?v=38 | `3d55965aefb80ac8eeba70b40abb7dd8f3a0cc66671e232e23244e0fe3082fa4` |

Both match reviewed c360 source. No credentials were emitted. The loaded live
chat had no image, so the driver explicitly reported interaction unavailable;
no model request, upload or synthetic conversation was created. Containment,
dialog/keyboard/focus, download bytes and raw-tab behavior remain established by
the prior exact-84 Chromium/Firefox shipped-asset test, with c360 fixture-only
correction and installed matching asset identity. Do not label those interactions
as live-tested or silently expand acceptance to unrelated backend/provider work.

## Final retention inventory and release conditions

Exact claim-status read confirms claim `5128a2c3-b7d5-4e16-a3bf-af85d9d215f7`
state `held`, adapter `confctl`, repository `vpsfree-cz-configuration`, selector
`cz.vpsfree/machines/aitherdev`, source revision
`ffbe893b6e74537d265bb646ad036d567259d6a0`. No machine release is permissible
before separately approved complete deployed-lineage integration and fresh
remote proof, settled effects and final exact-claim checks.

All roots below were checked against actual Nix registered-root output, not
only link existence. Store is local aitherdev. Session root prefix:
`/home/aither/workspace/ai/vpsfree.cz/work/2026-12-10-chat-image-display/gcroots/package-b-1/`.
Confctl generation prefix is the exact own configuration worktree plus
`.confctl/generations/cz.vpsfree:machines:aitherdev/2026-12-11--09-48-35/`.

| Root / metadata | Protected output or consumer | Retention / release condition |
| --- | --- | --- |
| session `application` | Selected s127 application | Keep through deployed hold, integration and settled forward-recovery needs; verify selected/profile protection before dropping redundant owned root |
| session `previous-application` | Previous hr9 application | Preserve original recovery contract and native-helper/launch provenance while deployed hold/recovery consumers remain; old-profile selection remains unsupported |
| session `previous-system` | Still-live vgg system | Preserve previous/current system recovery while rollout hold remains; retain authoritative system/profile protection |
| generation `toplevel` | Candidate zg4 system | Reproducible matching host/provenance receipt; preserve with generation while hold and integration evidence remain |
| generation `auto_rollback` | qd7 auto-rollback closure | Preserve intact generation/recovery metadata while hold remains |
| generation `devWorkspace.input` | l85 runtime source | Complete exact host input/source provenance through hold/integration |
| generation `home-manager.input` | qh7 source | Complete generation input provenance through hold/integration |
| generation `llm-agents.input` | lpf source | Complete generation input provenance through hold/integration |
| generation `nixpkgs.input` | qak source | Complete generation input provenance through hold/integration |
| build result/derivation JSON and prepared scripts | Exact graph/output/root and original command/recovery evidence | Small ignored local evidence retained until hold/integration/recovery is settled; source facts and decisions are preserved in this Markdown |

No product build/check remains running from implementer0. Build and auth drivers
were joined by lead; no unfinished package command remains. Removed only five
known own `/tmp/2026-12-10-chat-image-display-*` commit-message/formatter scratch
files (72,230 bytes), after confirming exact regular-file ownership and completed
consumers. No roots, confctl generations, profile links, services or peer data
were removed. Normal `nix-store --query --roots` also reported pruning its stale
automatic-registration links; no manual/shared root cleanup was performed.

Final clean heads: runtime c360567db432eb33fc7633094ec1f0e0489f7039;
configuration ffbe893b6e74537d265bb646ad036d567259d6a0;
workspace 14f4f711873d7e53aad4491ba35b6f3b3a9d3c82. Their graph/history and
no-migration conclusions remain unchanged. Lead owns daily tracking commit and
handoff; deployment/acceptance does not authorize session closure.
