# Portal unloaded activity rollout

## Intended inputs

- Runtime: 907c14ca67a9f6ad10bf114b084510a3f84ae283.
- Workspace pin: 58f9796af50b3d0c2b40aa0bc6f16f53a6db54a2.
- Configuration: 18a6854b20f91d98feb73be5d953eddd3888ae47.
- Deployment snapshot: profile-source; preserves installed extension
  39470c642bace7a09d25194aea30100575c5efe2. Its only semantic change from
  the installed composition is the runtime selection. The committed workspace
  retains its own default extension selection.
- Snapshot file-list/content SHA256: 23106f0fa9df8343bf8454aea030f687757edd8629827c627fb2119a5b90daf1; 660 files.
- Matching deployment contract passed for committed and deployment sources.

## Before activation

System and system profile: /nix/store/akwb3y9nqydy9nj4iv5crsk9kycnb6yd-nixos-system-aitherdev-26.05.20261121.94c3211.
Workspace: /nix/store/qd92rjc86aiw663nmn5vpmbcg8fc5sfb-dev-workspace-0.2.0.
Native Codex PID 3338117, invocation 0b6f782bb9f748c6912123f26c8ba403,
started 2026-11-27 13:17:07 CET; package unchanged at 0.165.0.
Portal healthz healthy. No active switch/deploy process observed; previous
maintenance phase complete with continuations settled and restoration complete.
No native pending transition.

## Authorization and recovery

User authorized implementation, aitherdev deployment through configuration and
master merges for the three affected repositories. Hold the exact machine claim
through activation and health/native-continuity verification. Keep the snapshot
and all system/profile roots through forward recovery. No reboot or archival.

## Verification

CI run 46016097070 attempt 1 for 907c14ca completed success: essential
application contracts and session-creation smoke. Local package/system batch
pending. Planned live check executes shipped display code on fresh transcript,
activity and recovery responses for three affected sessions, repeats after
refresh, and asserts native notLoaded plus verified Idle without execution changes.

## Result

Application profile activated and verified successfully. Machine claim released.

Deployment source relocated byte-for-byte to `/var/tmp/portal-unloaded-activity-profile-x9703b6y` because Nix
implicitly selects the parent Git repository for a plain path inside shared
tracking. Source digest remains 23106f0fa9df8343bf8454aea030f687757edd8629827c627fb2119a5b90daf1. Retain both snapshots through
activation/recovery. No Git initialization or source changes were needed.

## Build results and actual activation scope

Full package check, composed application build and configuration's aitherdev
build passed. Candidate profile: 2d3wrax9x2jl1b59zxi30nvmn93zdzir.
Only the application will be selected: runtime host scripts/modules are byte
unchanged from livebbe27c6, while current configuration includes a newer OS
Nixpkgs input. Skipping system switch avoids deploying that unrelated change.
Config runtime pin remains reviewed, tested and approved for master. Candidate
native Codex package exactly matches installed2rqw. All contract descriptors and
machine identity policy are unchanged; catalog only changes generated adapter path.

All three exact heads merged to remote master and merge claims released.
Machine claim18315baf-f895-449f-b495-fccc4c29dda1 held and verify-machine passed
for configuration18a6854b. Ordinary profile switch started with exact source/env;
profile-switch.log retains output. Actual health/native verification pending.

## Activation and live validation

Ordinary profile switch session24705 completed exit0. Selected package:
/nix/store/2d3wrax9x2jl1b59zxi30nvmn93zdzir-dev-workspace-0.2.0.
Codex compatibility and semantic observation contracts passed. Portal healthz
returned200/ok; session page returned200. Native PID3338117 and invocation
0b6f782bb9f748c6912123f26c8ba403 remained unchanged. System and system profile
remain on akwb3y9nqydy9nj4iv5crsk9kycnb6yd; timers are active after normal restoration.

Served /static/app.js SHA256 e09c0ec0884d869e07d3742d40a62f31b4b2cb4cbd8464e743ba835df70bc37d
exactly matches reviewed907c14ca. Executed its exported production projection
and recovery badge on fresh live transcript/activity/details responses for
2026-11-26-compressed-zfs-send, 2026-11-26-oauth-dark-theme and
2026-11-18-portal-idle-cpu. All returned available=true, active=false, labelIdle,
native notLoaded and recovery {state:idle,executionHeld:true}. Removing recovery
proof rejects each pair, preserving fail-closed behavior. This is live API plus
shipped-code validation; mounted rendering/refresh coverage passed in browser
regressions, not an automated full graphical browser session.

The first probe's Nix shell was accidentally selected from the large shared
workspace. Parent interrupted only its own pending evaluation (PID621196, exit1)
before node launch, then used the runtime checkout's declared shell. Probe9439
completed0 with all three assertions. A repeated live read is recorded below.

Repeat probe7378 completed0: observedAtMs/idleMs increased by34.271s,35.943s
and36.508s across the three sessions. All remained available Idle with
notLoaded/executionHeld. No native conversation was resumed by these reads.
Machine claim18315baf released2026-11-27T14:59:10Z; supported command confirmed
released. Master CI46019471144/1 subsequently completed success for the same907
head as the already passing feature CI. No further work remains.
