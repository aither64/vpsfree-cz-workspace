# Verification evidence and pending checks

## Current source and process ownership

Runtime head: 2dc9edd68c6915c0c3a9745e1507b6086bb6ad23. Production fix is
a54100f, unchanged since independent review. The test commit was amended to
correct browser hydration and response-body observation races and add diagnostics.
Current runtime build/VM is parent-owned exec session 34779, log archive-vm-5.log,
result runtime-build-5.json and exit archive-vm-5.exit. Commands use the repo's
Nix environment. Fresh utility launch became unavailable, so the main visibly
uses dev-session-monitor's fallback. No second agent polls these logs.

Consumer batch at preceding runtime 4a61653 completed exit 0 (consumer-checks.exit).
Workspace c726b880 and configuration 3f933078 selected 4a61653. All workspace
flake checks, application build and aitherdev system build passed. Logs:
workspace-checks.log, application-build.json/log, system-build.log. Configuration
generation 2026-10-17--21-15-02 was built, never activated. Final consumer pins
must advance to the final passing runtime and consolidate each stream to one
commit before final exact-generation preparation/verification.

## Completed quick checks and review

- Positive new CLI dispatch test fails on original installed implementation.
- Fixed focused Ruby: 4 tests, 66 assertions, no failures/errors/skips.
- Existing focused Go archive-worker/command tests pass.
- Ruby, Node and Nix syntax, whitespace and VM derivation evaluation pass.
- Independent Astra/xhigh review covers all four lanes and complete history.
  Important R1 browser retry hydration fixed and accepted; no production defect.
- Same reviewer assessed the three initial final ranges and mechanical consumer
  pins; no migrations, obsolete history or repeated streams. See review.md.
- Final test follow-ups are bounded observation corrections, with production
  code/format/interfaces unchanged. Keep actual reviewed ranges distinct from
  amended test heads; do not claim the reviewer directly tested later revisions.

## Packaged attempts

1. de58aa1, archive-vm.log: failed after 663s before POST. Browser test armed an
   unhandled response promise before controls were ready. Source app.js awaits a
   dynamic conversation import before binding handlers; the initial operation
   GET at line 3413 establishes readiness. Fixture now waits for that GET and
   attaches both submit/response failures through Promise.all.
2. bd8392d diagnostic-only build, archive-vm-2.log: main explicitly interrupted
   its exact Nix PID after finding the hydration issue, before another full test.
3. 4a61653, archive-vm-3.log: real archive completed all journal/retirement phases,
   removed owned checkout and returned CLI exit 0. Revival POST returned 202.
   Fixture then read JSON after click/navigation finished, causing Playwright
   Network.getResponseBody identifier loss. Read body in the response promise,
   before awaiting click/navigation; production behavior unchanged.
4. 68f880f, archive-vm-4.log: superseded/canceled while building, after static
   reasoning selected persisted receipt reads over timing-sensitive CDP bodies.
5. 2dc9edd, archive-vm-5.log: failed at restart/Retry after dirty archive/revive passed. Browser confirms actual POST 202, then
   authenticated API context reads the durable operation receipt. Must establish
   restoration and all remaining restart/interruption/recovery/offline scenarios.

VM registration exercises an existing portal shutdown timeout (150s) before
its final portal start. This is pre-scenario startup, not archive failure; do not
hide it with shorter test-only shutdown settings. Retain observed timings.

## CI and rollout limits

Superseded CI 39059723595 at de58aa1 failed at the same browser timeout;
superseded-ci-failure.log preserves its evidence. 39059370730 at 174281a also
failed. Cancellation API returned 403 for the token, so no cancellation claim.
39060814644 tests 4a61653; a later push selects 68f880f and needs its own final CI.

No production activation or incident retry has occurred. Aitherdev reservation
was observed held by 2026-10-17-team-delegation; never bypass or poll it. Prepare
and submit only reviewed exact final sources under own coordinator ownership.
Native owner conversation is 01a14b32-6b9f-77b2-bc03-ec373d10359a, roster null;
external main retains execution responsibility. User's explicit master-integration
approval has been requested asynchronously and has not arrived. Do not infer it.

## Queued-start correction and final candidate

Runtime b3b932982c570b97e350ad8e7f43829debb57cbe adds the second production
fix. Focused queued-worker regression fails against original worker status and
passes with the fix; full focused Go worker/command group passes in 0.268s.
An isolated live systemd service queued behind a oneshot reported inactive/dead,
Job=324336, ExecMainCode=0, ExecMainStatus=0. Probe units were stopped. Actual
VM5 unit states were not logged, so retain that inference honestly.

Same independent reviewer accepted complete runtime range through b3b9329, all
four lanes, no findings. Parent launches VM6 only after this review: session
38317, archive-vm-6.log/exit, runtime-build-6.json. Consumer batch at final
workspace 5b61c017 and config f4db25aa: parent 39886, consumer-b3b9329.exit,
consumer-b3b9329-driver.log; generic workspace/application/system logs now refer
to this final batch. Composition passes and each consumer has one pin commit.
CI 39063367875 tests b3b9329, observed by parent 93612. Fresh watcher launch
is unavailable in current tool interface; parent monitoring fallback announced.

CI 39062104149 at preceding 2dc9edd failed in recovery Retry with the same
code/status 0 false worker failure; complete failed-job evidence is retained in
ci-39062104149-failure.log. Its fast job passed. This independent occurrence
affects the same worker interpretation; do not accept a rerun without the fix.

Final consumer history reviewer: original collaboration reviewer cannot be
reliably assigned another turn through this interface; a fresh native CLI
Astra/xhigh reviewer follows current installed default lead_reviewed policy,
catalog bd3278a2715ea7377f94f9a2ef011b9c7cf0897994477222aa8f9760b7f59146.
Read-only, General/history lane, no source changes or long checks. Exact launch
settings and native thread evidence are retained in final-consumer-review-events
and the CLI session metadata. Review does not substitute for VM or deployment.

The native Luna observer exited incomplete while all three parent-owned operations
were still running. Its CLI stderr records unsupported wait-tool calls. No parent
acknowledgement was sent, despite that statement in its report. Do not rely on
that assertion or regard absent exit markers as failed checks. Parent retains
all original execution handles and resumed bounded monitoring; no duplicate runs.

VM6 at b3b9329 failed after local archive succeeded: archived() asserted its
cached target had already refreshed. Source docs/workspace-portal.md explicitly
makes operation GET cache-only; fast-pass tests preserve old sampled targets.
Keep strict terminal check and separately wait for target publication, at most
60s, bound to the same receipt. All data/index assertions remain.
CI 39063367875 passed original dirty roundtrip and portal restart/Retry, then
recovery Retry archived locally, but subsequent revival POST returned 409. Its
failed-job log is ci-39063367875-failure.log. New direct admission regression
confirms completed old JournalExpected receipt is rejected with 'An accepted
lifecycle journal cannot be replaced. Retry that operation.' Failed/paused and
real pending journals remain fenced after the correction.

First focused newTestServer checks accidentally loaded the host's configured
provider catalog and failed fixture construction with invalid provider state
identity. This is independent of production behavior; explicitly select absent
DEV_WORKSPACES_CODEX_PROVIDERS for isolated focused tests, matching Nix build's
empty HOME. With this isolation, new positive regression fails on the original
admission condition with HTTP 409 as expected. No host config was changed.
Consumers at exact b3b9329 passed all workspace/application/system checks,
consumer-b3b9329.exit=0; generation 2026-10-17--21-47-59 built, never activated.
Its complete consumer logs are copied to preceding-b3b9329/. New production
correction means these are now preceding-revision evidence, not final acceptance.

CLI reviewer resume does not inherit original model/access automatically: the
first resume used ambient gpt-6.1-sol/danger-full-access despite prompt requesting
saved Astra settings. Native turn metadata caught this before acceptance. Exact
owned process was interrupted (exit1); its report is not accepted. Resumed same
independent identity with explicit restoration of original Astra/xhigh/read-only
CLI settings; verify native metadata before accepting the actual final report.

CI39064379504 exact d3c5630 archive job117488809350 PASSED all four packaged
scenarios in8m42s. Authoritative head/job status saved in ci-d3c5630-status.json;
full workflow fast job is still running. VM7/package parent96793 remains running
locally. Consumer final refresh now proceeds based on exact published-runtime
gate success; local VM result must still be inspected independently.

Full CI39064379504 at exact d3c5630 PASSED: archive8m42s and fast10m53s;
host job skipped by declared policy. Final authoritative run/job identities are
in ci-d3c5630-final.json and parent watch exit0. LocalVM7 and final composed
batch remain pending, and deployment remains unprepared.

Final exact acceptance PASSED. Local VM7/package exit0 at d3c5630, including
all four subtests and cleanup. runtime-build-7.json binds actual derivations and
outputs. Final consumer batch exit0 at workspace92232b83/configc9fff005:
workspace checks and application build passed; system generation22-11-34 built
at final config commit, toplevel207n8x5slpga2mijjy972iapdfd3z2yb. Full CI39064379504
passed, exact final identities in ci-d3c5630-final.json. No unexpected kernel
builds. All reviews accepted before relevant long checks. Preparation starts
through installed coordinator with exact checksummed evidence; no activation yet.

Coordinator machine preparation first failed checkout hook with missing Bundler
gems (exit75). Retried in config Nix environment with existing absolute BUNDLE_PATH;
preparation passed. Source reuse skips a new checkout event, so reran ordinary
same-head detached checkout in exact retained source with declared Nix/Bundler
environment; checkout hook passed. No hook bypass or source changes. Nix shell
printed a readiness banner before JSON; preserved raw stdout separately and
extracted its one complete JSON object as the machine snapshot. Profile snapshot
passed selected candidate Codex protocol/semantic compatibility. No activation.
