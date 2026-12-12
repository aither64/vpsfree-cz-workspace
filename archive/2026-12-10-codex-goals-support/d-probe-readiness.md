# D: native-preflight stand-in readiness

Owner: implementer1. Source-only correction ready for lead acceptance; P4 owns later staging and a separate logical baseline-test commit. No index, commit, history, production probe or other owner's source was changed by this package.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-10-codex-goals-support/

## Failed evidence and diagnosis

Inspected DW head: `cd191e067abc4892f48a51daeea9830886a67280`. CI run `48545204035`, attempt 1, Essential application contracts job `149147391166`, step 7 failed `WorkspaceHostTest#test_native_preflights_isolate_home_sqlite_logs_and_cwd_without_changing_parent`: expected four child records, observed three (old source line 84). Existing downloaded log: `p2-ci-48545204035-149147391166.log`, lines 7829–7832; duplicate tail at 7859–7862. No new download, observer, workflow retry or dispatch was needed.

The four stages are registration app-server, synchronous version capture, synchronous schema generation, and compatibility app-server. The successful validation sentinel and path/order constrain the missing record to an asynchronous app-server in refusal mode. In successful socket mode, the existing startup record precedes the socket binding required for parent success.

The refusal test accelerated each production polling sleep to 2 ms, so 150 iterations could terminate a child after about 300 ms without observing its initialization or installed TERM trap. Deliberate socket refusal and a child killed before initialization therefore produced indistinguishable expected errors. The exact missing historical stage and timing remain unknown: CI scratch was removed and child diagnostics were discarded. This is a demonstrated fixture readiness ambiguity, not a claim about CI CPU pressure or a reproduced historical failure.

This test uses a Ruby stand-in, a locally constructed registration plan and a stub schema validator. Real Codex 0.174 goal capability/preinput behavior does not execute. Production anchors inspected during diagnosis: `libexec/workspace-host` registration probe at 2582, compatibility check at 4107, version capture at 4233, synchronous capture helpers at 4348 and 4485.

## Localized correction

Only source path: `test/workspace_host/commands_and_locks_test.rb` (32 additions, 2 removals). Exact corrected file blob: `9f97fc5b80a7ee3822e5fd56005e36c54e316572`; rechecked unchanged when completing this handoff.

Before accelerating deliberate refusal polling, the test now waits for the corresponding stand-in's existing complete JSON startup record. That record follows TERM-trap installation. The existing singleton sleep override performs this readiness wait once for registration and once for compatibility, then retains its accelerated 2 ms polling. A five-second test-only readiness bound reports the failed stage, observed records and captured stand-in stderr. The four-record assertion also includes these diagnostics.

Refusing stand-ins intentionally delay initialization by 0.4 seconds, exceeding the old approximately 300 ms polling window. This exercises the corrected startup ordering; it does not increase the parent polling timeout. Production polling remains unchanged. Four child records, two joined app-server processes, environment/private-storage/cwd isolation, cleanup and unchanged parent-state assertions remain intact. No harness, production setting, schema, persisted format or migration was added.

## Focused check

Run once through the supported aggregate runner in the repository Nix environment:

```sh
nix develop --command ruby test/workspace_host_test.rb \
  --name '/\Atest_native_preflights_isolate_home_sqlite_logs_and_cwd_without_changing_parent\z/'
```

Result: exit 0; seed 59631; 1 run, 118 assertions, 0 failures, 0 errors, 0 skips; 3.081443 seconds. Retained command output: execution session 98534, completed. Assigned-file `git diff --check` passed. No source input changed afterward and no unchanged check was repeated at handoff.

The check covers both socket-success and deliberate-refusal branches with delayed refusal startup. It invokes only the stand-in and stub validator. No actual native run, broad suite or CI rerun was performed; none is claimed. Original historical CI stage/timing remains unresolved. Full branch review and final integration are owned by the lead's existing process.

## Handoff boundary

P4 should stage this file separately from goal P2 corrections, preserving the separate baseline-test correction provenance. Other owners' Ruby/Go changes remain untouched. No owned command or child remains active. General product documentation needs no change for this test-only synchronization fix; this record retains its incident evidence and verification scope.
