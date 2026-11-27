# Native monitor fix rollout

## Authorization and scope

User instruction in this conversation on 2026-11-27:
> if it needs to be deployed to aitherdev, do so using vpsfree-cz-configuration. then merge it.

This authorizes deployment of the fix to aitherdev and integration of its source
and required configuration/workspace pins into their remote master branches:
- git@github.com:aither64/dev-workspace.git
- git@github.com:vpsfreecz/vpsfree-cz-configuration.git
- git@github.com:aither64/vpsfree-cz-workspace.git (registration `workspace`)

The source is reviewed and verified at e5b83540e8de9f9f787308675fb212e497afc233,
based on 066691a37851742bbc47179c32b0077b0b0a016f. Fresh source fetch confirms
the base has not advanced. There are no migrations or new persistence formats.
Configuration owns the host contract; the workspace user profile owns the app.
Preserve the extension revision and all unrelated inputs.

## Preparation

Selected predecessor application:
`/nix/store/0b87p0xy0acfs2kn7m20isa196my848p-dev-workspace-0.2.0`.
The previously tested candidate and full input graph are in verification.md.
Prepare final composed source separately and retain the resulting graph/output.

Configuration base: 6c6ef64f766c76896c917dfa7bf73de1f5652ea8.
Workspace base: 3a95fe8284de1e5e5c2e63b5b102d15399d2fb8f.
Configuration worktree creation completed but its post-checkout hook lacked
locked Ruby gems; repair the own-worktree environment before commits and register
that existing worktree through dev-session. No hooks were bypassed.

## Deployment and recovery

No deployment or machine claim yet. Prepare/copy, then acquire the typed
`vpsfree-cz-configuration` / `cz.vpsfree/machines/aitherdev` / `confctl` machine.
Inspect dry activation; deploy system then switch the workspace profile with
its exact claim and session identity. Preserve native daemon and foreign runtime
operations; do not inspect livepatch private evidence or change its worktree.
Use ordinary switch/journal forward recovery for an interrupted profile change.
Keep predecessor system generation and package roots. Do not erase operation
fences or receipts to pass activation. No reboot is authorized or planned.

After verifying deployment effects, integrate with separate short repository
claims. Hold the machine until complete deployed lineage is freshly proven in
remote defaults; inspect/release/verify the exact owned claim. Leave session open.

## Final pins and preparation receipts

Configuration: `41af431cd1d6816a736f187da810aa16f43992f6`.
Workspace: `27edd728019a3909af329bafa6350841a58e3e0b`.
Both published to the session feature branch over SSH. Hook setup repaired in
the configuration Nix shell; generated Nixfmt/commit hooks passed. Workspace
has no declared hook framework or executable hooks. Composed deployment contract
passed and independent supplemental history/compatibility review found no issues.

Before activation, local current system and system profile both resolve to:
`/nix/store/favk592yk1n5fr3v6ihsr2qsi9p7qxgq-nixos-system-aitherdev-26.05.20261122.0dc498b`.
Native service `workspace-codex@vpsfree-cz.service` has PID 3338117; active native
package resolves through `/nix/store/2rqwqchjlv6l2nw5l491pkhvrsijn50c-codex-package-0.165.0/bin/codex`.

Build operation `2e0cac78b8594eeeb610fe4b8795b50f` owns the exact build-rollout.sh
batch, utility `01a21e79-f504-7a60-9bb0-4874a17726cf`, accepted native turn
`01a21e79-faed-7ea3-98bc-0b320dc9082f`, selected Luna/low, full-access/never,
catalog `4ae58b06cf34c345d952f2ce0288a78d739c5ee06584292062220a217e7f7922`.
No duplicate command or secondary watcher launched.

## Build result and old-utility recovery

The exact build batch exited 0, tool session 51199, terminal tool chunk 3348c4.
System generation `2026-11-27--20-28-28`:
`/nix/store/cz4cj84w64bazrsv2ywqndrqasbrzz15-nixos-system-aitherdev-26.05.20261122.0dc498b`.
System derivation: `/nix/store/qw0nm375infds0kgs5cj72bvbjnbsxv3-nixos-system-aitherdev-26.05.20261122.0dc498b.drv`.
Final profile: `/nix/store/fk7yl24hc06qs5rh82x81nmbdqh4i25c-dev-workspace-0.2.0`.
Profile derivation: `/nix/store/pzxpfbkizrr9w1xpq0987j8kc63hm4sk-dev-workspace-0.2.0.drv`.
Deployment-contract check output: `/nix/store/k0wz527pp8qslzdlhcx14sy8f7zfm5jq-dev-workspace-deployment-contract-tests`.
Native ELF is unchanged at `/nix/store/2rqwqchjlv6l2nw5l491pkhvrsijn50c-codex-package-0.165.0/libexec/codex/bin/codex`.
Complete graphs/outputs: artifacts/configuration-input-graph.json,
profile-input-graph.json, system-generation.json, profile-build.json.

The predecessor utility launched once and finished, but repeated forbidden
operationId/id selectors in report calls. Its runtime synthesized terminal
incomplete. Reconciled the original own-utility transcript: 46 calls all have
completed outputs, exactly one command launch, session 51199 exited 0, and
bounded exact-argv process check found no remaining source process. Resolution
`0bab9b47a3ed41a19c2f9acb7f7ce86d` was accepted after native proof; it clears
external effects only and preserves immutable incomplete. No build rerun,
report rewriting, utility retirement or session lifecycle action occurred.

## Activation ownership

Copy-only confctl preparation completed successfully for exact generation
2026-11-27--20-28-28. Machine claim
`9c5509e5-4282-4878-ad7a-d5fc0cac2017`, owner
`7591cb0f-95b7-4e0f-8696-bb2cc43b8f40`, was granted and authoritative status
confirmed held. `verify-machine` confirmed configuration head 41af431c and
identifier `machine:github.com/vpsfreecz/vpsfree-cz-configuration:cz.vpsfree/machines/aitherdev`.
Resource key: `machine:logical:v1:cb77153513b8abe5862c83655296e6d791660d990494b7f4d037246a0064aa23`.
Dry activation is the next gate; no repository claim is held.

Dry activation completed with exit 0; `nix store diff-closures` reported no
version/size changes. System switch through confctl completed with exit 0.
Both systemd SystemState=running and firewall.service ActiveState=active health
checks passed. /run/current-system and /nix/var/nix/profiles/system both point to
the built cz4cj84w system. Native daemon PID stayed 3338117. Confctl log:
`.confctl/logs/2026-11-27--20-36-01-confctl-deploy.log` in the owned configuration
worktree. User-profile switch started with the exact machine claim; output in
artifacts/profile-switch.log. No reboot or native interruption was requested.

User-profile switch exited 0. `workspace-host status` selects the built
fk7yl24h package. Portal service restarted healthy and /healthz returned
{ok:true}; naming socket accepts connections. Native service retained PID 3338117
and the exact 2rqwqchj ELF, with this conversation continuing. Current-system and
system-profile links remain at the built cz4cj84w system. Selected coordination
guide content is byte-identical to the guide read before deployment (apart from
its selected-package header).

Installed smoke operation `1a94bc88b5c14714a6e28b24b6502430` accepted with the new
selected package, retained Luna/low policy and utility
`01a21e85-89a5-7ec0-907e-6452ae2d65a4`, turn
`01a21e85-8f0f-7e82-8dda-78205adde439`. Its envelope explicitly assigns exact-once
local execution and its bootstrap is neutral bookkeeping. Uses the formerly
failing neutral brief and writes only its own installed-smoke-output marker.

## Installed smoke acceptance and limits

First installed shell-text smoke launched once, reported exit 0 and reached
launch.state=terminated. Inspection found its model had reconstructed shell
quoting incorrectly, adding an extra backslash line to the marker. It is not
accepted as proof of exact argv semantics; preserve artifacts/installed-smoke-*.
This is an existing model-to-shell translation limitation, distinct from the
self-polling/orchestration defect. No generic exactly-once process supervisor is
introduced by this fix, and prompt compliance remains model-dependent.

Separate script-path operation `60cb05a07951467baa7b027e83a69120` executed the
exact registered /bin/sh script command, exited 0, produced exactly one expected
`installed-script-launch` line, reported terminal passed, and reached terminated.
No tool session remains. The new neutral brief no longer leads to self-status
polling. This is the accepted postdeployment exact-command smoke. Both operations
used only this session's own evidence and worktree.

## Integration and machine-release proof

All approved branches were fast-forwarded with ordinary hooks and non-force SSH
pushes. Their exact deployed heads equal freshly read remote master heads:
- aither64/dev-workspace: e5b83540e8de9f9f787308675fb212e497afc233.
- vpsfreecz/vpsfree-cz-configuration: 41af431cd1d6816a736f187da810aa16f43992f6.
- aither64/vpsfree-cz-workspace: 27edd728019a3909af329bafa6350841a58e3e0b.

No rebase, equivalence substitution or migration was needed. Full deployed
feature lineage is literally integrated. All unchanged dependency identities
remain in the complete input graphs. Source repository claim 78710bbd-613d-4196-a163-584af0ec88d4,
configuration claim 49708aa9-eb45-4537-accc-e5692f046f88 and workspace claim
51987365-b520-45dc-b4a9-2d92d98abff8 were explicitly released immediately after
remote proof. Workspace integration also held the nonblocking tracking lock and
preserved unrelated dirty files and staged entries.

Before machine release, authoritative status confirmed exact own claim held;
current system/profile outputs still equal deployed outputs; activation commands
are complete; the build's effects are resolved and both smoke utilities are
terminal. Fresh remote equality proofs are in artifacts/final-remote-proof.json.

Machine release returned released, revision 3, at 2026-11-27T19:45:51Z; an
independent authoritative claim-status read confirmed released. All repository
claims were also released. Post-merge CI is observed without a machine hold.
No cleanup or lifecycle transition was requested. Temporary detached merge
worktrees remain under artifacts/integration/{dev-workspace-target,configuration-target}.

## Final CI and completion

Post-merge Check run 46058576473, attempt 1, passed at exact deployed/integrated
runtime head e5b83540e8de9f9f787308675fb212e497afc233. Runtime-ci operation
d48c4de093634e449fd968637b1cc2bd recorded terminal passed and accepted delivery;
authoritative status confirmed completed/success, observed at
2026-11-27T19:52:45.25728673Z.
https://github.com/aither64/dev-workspace/actions/runs/46058576473/attempts/1

All delivery work is complete. Session lifecycle is recorded complete while the
session remains open. No archival, deletion, stopping, retirement or cleanup was
requested, scheduled or performed by this completion update.
