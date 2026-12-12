# Installed tooling acceptance

Current source target: a2bec2eb42aaa99f53065333d0b99d22b6d8debd.
This records distinct native operations; source fixes and quicks are separate.

1. First four-output Nix batch: native1/94.437330s. Raw
   /tmp/confctl-tooling-installed-v1/hook-nix-{run,status}.json,
   hook-nix.stdout/.stderr and batch-status.json. Synthetic ordinary goModules
   attempted direct network because GOPROXY was impure; policy fixture parsed
   mixed Nix warning+JSON; installed fixture leaked CONFCTL_HOOK_TOOLS to strict
   production trust. Checker package's owning tests did pass during this batch;
   aggregate did not. Dependent steps were unreached.
2. Corrected root-owned representative driver with exact selector filtering:
   fresh pinned-catalog Luna/low current719 run native1/17.1945177s. Raw
   /tmp/confctl-tooling-representative-v1/current719-{run,status}.json,
   current719.stdout/.stderr and selection.json. Prepare/trust/install succeeded;
   initial real commit failed Lefthook Git discovery in detached non-Git snapshot.
   This is production composition, distinct from first test harness issues.
   Architect finite correction: delivery-reset-design.md:520, separate owned
   runner Git repository; lower semantics remain in original staged snapshot.
3. Fresh Luna/low expected replacement refusals, same immutable source:
   /tmp/confctl-tooling-local-replace-v1/{batch-status.json,localReplace-status.json,
   escapedReplace-status.json,*.stdout,*.stderr}. Each native1/2.9094s and2.9116s
   with actual "filesystem-local replace" diagnostic. Both expectations met;
   no successful-build/native0 claim for these refusals.

First three test-side fixes frozen at69691ac4 (three paths) with tests/vet/
format/Nixfmt/parse/whitespace0, installed tiers explicitly skipped. Source packet
/tmp/2026-10-09-evaluate-confctl-rewrite-language-tooling-delivery/installed-fixture-ready.json.
Production runner correction remains in progress, then root prose/ordinary owning
fold and affected independent review precede selected installed retries. No
installed semantic/current719 success, normal package/platform or whole-product
acceptance established. All operations above finished; no watcher remains active.

Pinned catalog digest437585347ac8b2cdbf498a169d8871e684f3f61ccf1dd48e8589d79ef9629abd
utilities.verification_watcher = gpt-6-luna/low, workspace_write, operation lifetime.
Source /nix/store/xk43n5dbm0dcip3yigxi8fsbsy8zdpn3-dev-workspace-0.2.0/share/dev-workspace/agent-teams.json
and its matching utilities/verification_watcher-low.toml were inspected before
fresh watcher selection. Original parent-owned first batch is complete and did
not transfer its native execution handle to a watcher.

## Final runner/R1 installed batch v2 — native1, partial pass

Fresh Luna/low utility watcher, exact toolingecce6c899405b852cd452585472a353d4270241c,
releasedtree04150fcb. `/tmp/confctl-tooling-installed-v2` selected immutable
source, commands.json and selection-status.json; all original v1 failures retained.
Batch174s/native1, no kernel escalation/cancellation or still-running process.

- Rooted dev-tools native0/76.9484s.
- hook-policy + synthetic dependency + basic installed chain native0/59.9696s.
  Actual TestInstalledHookTrustCommitAndRestore passes6.69s; actual
  TestInstalledOfflineGoModules passes34.46s.
- Actual pinned Git/Lefthook/lower checker opt-in native0/18.3034s outer,
  package6.729s; all5 partial-Go/invalid-staged/empty-author/valid-message/
  empty-message cases pass with expected statuses and cleanup assertions.
- Actual current719 native1/19.4324s: prepare/trust/install succeed; first
  git commit precommit child exits1 in0.16s with blank diagnostic output.
  No representative semantic pass or cause inferred. Imp5 read-only diagnosis
  selected before any fresh diagnostic retry.

Exact commands/raw/status: dev-tools,hook-nix,pinned-runner,current719 files,
batch-status.json and watcher-status.json. No result is reclassified. The
current719 failure does not negate bounded synthetic/pinned passes. Existing
expected filesystem replacement refusals remain native1 and separate.

## Current719 diagnosis v3 and corrected v4

V3 fresh Luna/low diagnostic native1/10.42s preserved raw command status and
base64 stdout/stderr before failure. Direct launcher under the same sanitized
environment also failed; lower stdout654B/stderr0 explicitly reported missing
9701 file proxy in the Nix sandbox. Root's literal-path `toString` context was
`{}`; original go-tools derivation inputs lacked both proxy path and qgvm drv.
This is a root-owned external fixture dependency error. First schema-reader
inspection assumed old nix derivation JSON layout and raised AttributeError;
reading actual version/derivations/inputs schema then established the input set.
No production code/trust/proxy policy changed. All v3 raw evidence remains at
`/tmp/confctl-tooling-current719-diagnostic-v3`.

V4 supplies `extension.goModuleProxy` from the owning producer and asserts exact
9701 output identity. Same check.py records separate native streams, direct
launcher before first Git commit and stale diagnostic across stdout+stderr.
Fresh Luna/low native0/63.082s, no escalation. Tools mr9gd5pm; check drv2252hp00
outputaa9gwwpd1553zhzykzx7vh1j4wqgh64b rooted by
`/tmp/confctl-tooling-current719-v4/result`. Actual direct semantic check, two
installed commits (including partial-Go staging with invalid working bytes),
stale-manifest refusal and restore all reach expected statuses. Actual Go1.26.8
file-proxy extraction/tests pass; parent cleanup returns success. Both ordinary
hook phases run. This is current719 semantic acceptance, separate from final
published-SDK/config adoption and further explicit rebinding/retrust coverage.
Raw selection/check.py/check.nix, command records/base64, watcher/batch statuses
and separate stdout/stderr retained under v4. The v2/v3 failures remain failures.
