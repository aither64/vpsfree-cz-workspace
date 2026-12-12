# Portal session repair rollout

Deployed and verified on aitherdev, 2026-12-10. The user authorized repair and
application deployment. Integration and lifecycle actions remain unapproved.

## Selected source and package

- Runtime e06f9fee3d02eb7ebdfdc8c441e7457ee1951c13
- Workspace a825c7ac3e4b1d81b1f48fd94b2e3445595d1f6e
- Configuration bfd7711f81c7399aecf4aa181050b6ca288759ef
- Unchanged extension39470c642bace7a09d25194aea30100575c5efe2 and
  codex-web d69f424f00757c503f34ec54aab0aa118ec137e4
- Profile359/output: /nix/store/9lwq98ky4019yd8frm5704yp9ba14phv-dev-workspace-0.2.0
- Derivation: /nix/store/jq29ail6xn25q0wim2vgqr2bydy82d96-dev-workspace-0.2.0.drv

Predecessor profile358/output:
/nix/store/gq59kakmvh6lwj97biziq072dfx78m8p-dev-workspace-0.2.0.
Unchanged system:
/nix/store/vgg27nhz4276gm838jr9qfnbgs1f314q-nixos-system-aitherdev-26.05.20261204.64ac961.
Unchanged native Codex0.174.0:
/nix/store/bw7sgyqydxn8694d5w1xxn89dj7ag7qs-codex-package-0.174.0/libexec/codex/bin/codex.
No system build/deploy, native restart, migration or new runtime capability.

## Execution and verification

Independent final review and asset addendum passed; exact-head
CI48515443617 attempt1/workflow354263807 passed. Final composed build passed,
with candidate-final registered root. Both exact locks passed
bin/check-dev-workspace-deployment. Build output is now protected by registered
/home/aither/.local/state/dev-workspaces/profile-359-link.

Schema2 machine request9c54f130-215e-4788-baf9-cd45023b3d83 acquired held at
09:42:38UTC, ownerc14917a6-c498-484d-a56c-1055b137c42f, exact configurationbfd7711f.
verify-machine returned the intended canonical target before activation.
Parent command37493 ran ordinary workspace-host switch --source pointing at the
workspace worktree, with explicit DEV_SESSION_SLUG, DEV_SESSION_WORKSPACE and
DEV_WORKSPACE_CLAIM_ID. It exited0; deployment-final.log and deployment-final.exit
retain the result. Protocol/local semantic contracts and compatible Codex passed.
The isolated native probe's PATH-alias warning did not fail its contract check.

Portal restarted from PID982954 to1884880; native PID246026 stayed running.
Autoarchive/tracking-sync timers were recreated by activation and are enabled and
active. The native model-list probe returned11 models, naming returned1 at
naming-138745361/app.sock. Health/root/target-session HTTP200.

Read-only live-verify.cjs fetched /static/app.js?v=103 and proved byte equality
with the final source, SHA256
6d15416b9501ced5e21be8d7dccafc87bffc69f342f8ff3a9693d11a834cc40e.
Root and session templates reference v103. Fresh target feeds were run through
the actual served projector and existing mounted-renderer harness. At09:45:58UTC
both showed available activity, Idle and timing totals. Native systemError and
failed-turn identity stayed truthful, Daybreak/xhigh and active/unheld session
were preserved. Filtered evidence is in deployed-display.json; no transcript
text retained. deployed-runtime.json records service/path continuity. Existing
browser tabs need a reload. This is served-code/harness evidence, not a screenshot
of the user's tab. No live provider switch was initiated or timed.

## Recovery and retention

Forward recovery uses the same ordinary profile switch or a compatible corrected
candidate. Preserve original activation evidence and claim if any new failure
appears; no backward profile selection or native restart is requested.
Machine claim remains held, independently confirmed after activation, until all
three deployed feature branches and dependencies have remote-default integration
proof and deployment effects remain settled. Deployment grants no merge approval.

Initial candidate34c095bd/workspace28cf7485/configbe9a366a passed its build and
CI48512877876 but was never deployed. Its output
/nix/store/1p5z592lncc0y7nszsk2m2b350ah6fjn-dev-workspace-0.2.0 and derivation
/nix/store/aq5zwmpmjhf56669azy9mdlwpg0mn4b8-dev-workspace-0.2.0.drv were superseded
by the asset-only final candidate. Original review/build evidence remains.

After final verification and registered profile359 root proof, removed only this
initiative's candidate and candidate-final links, negative-controls directory
and15MB compiled probe. No process/mount references remained. Probe source and
small logs/results are retained as reproducible review/recovery evidence. The
benchmark fixture helper cleaned its disposable data. No store path, peer data
or session lifecycle state was removed. Nix roots queries reported pruning stale
auto-root indirections; no corrective restoration of absent targets is needed.


## Communication follow-up deployment

Runtime57aebea9033e3dd683e9563e57801ff4593c814a, workspace
2dddf8739b043d944dd139b90d60b33cf68d02bd and configuration
61b29b4bc237ffc694d9de4de9197be077accbd6 are the final candidates.
Consumer pin streams were consolidated to one commit each, preserving the
profile359 lineage above. Exact final lock contract passed. Existing held claim
remains the owner; final mapping verification accompanies activation.

This update requires a managed helper cutover: livePackageSwitchPolicy changes
3→4; reporting policy4, native0.174.0 and persistent formats are unchanged.
The selected source retains ownership of its maintenance operation and recovery.
All transient commands must finish before cutover. Preserve source/target roots,
actual launch evidence, stable IDs and saved tuples. Do not edit the registry or
recovery permission to force delivery. Original messages remain held/no options/no
receipt; envelopes have SHA256 cbf67bf566648bc9493d5012c073c6cb0205803662432ff50121bed02df8f88f
and1d1585b8af5b4b1c7a322139ecea8a6967368c4ac2fe2f3d3e2516f1d988511b.

Candidate GC root planned at gcroots/communication-candidate on aitherdev's store;
retain through deployment and exact selected-profile root proof. Live profile359
remains the source root. No active maintenance was found; latest retained operation
is complete. Fresh launch/service snapshots will accompany activation.

Final composed build passed at workspace2dddf8739, output
/nix/store/127sqkky3yn4i0rxddspgm8cqws2x6l6-dev-workspace-0.2.0, derivation
/nix/store/l04cs1bl4j5w4dfcy9f4nkdc08a944ll-dev-workspace-0.2.0.drv.
Watcher verified registered gcroots/communication-candidate protection.
Source launch package is blh64kq8nrj52xf45q5cyzx519c07c5q (live policy3),
selected profile359 is9lwq98ky4019yd8frm5704yp9ba14phv (live policy3),
candidate127sqkky3yn4i0rxddspgm8cqws2x6l6 has live policy4. Reporting policy4
is unchanged. Filtered pre-cutover identities are in communication-runtime-before.json.

### Completed activation

Profile360 selected the exact candidate127sqkky3yn4i0rxddspgm8cqws2x6l6.
The ordinary --pause-timeout900 switch exited0; maintenance
81c0dbf8-7db6-473e-be3f-51e11c6356c0 completed with continuations and restoration
settled. Seven active participants were preserved through managed pause/resume.
The earlier operatione9718919 timed out before native cutover and was fully
cancelled/restored through its original recovery command. No direct state edits.

Actual launch policy4, serving helpers and portal executable match the selected
package. NativePID2771111/portalPID2788920 are active; system and Codex executable
are unchanged. Health/native/naming checks passed, and both original messages
have delivered receipts at11:30:21UTC, with unchanged grant, IDs and envelopes.
Final evidence: communication-runtime-after.json, communication-after.json,
communication-deployment-long-grace.log/.exit. Profile360 rooting replaces the
session candidate root; the probe binary was removed after its checks exited.
The held machine claim remains until all deployed feature lineage is merged.

### Integration and release

After the user said "ok, merge it", runtime57aebea9, workspace2dddf8739 and
configuration61b29b4b were fast-forwarded and pushed to their remote master
branches. Fresh exact equality is in merge-proofs.json. Profile360 remains
selected; maintenance81c0dbf8 is complete and settled, native/portal services
remain active, and local portal health returns HTTP200. Claim9c54f130 was
released at12:03:59UTC and its released state independently reread. No further
deployment was needed for these unchanged tested heads.
