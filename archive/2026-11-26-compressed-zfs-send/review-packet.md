# Compressed ZFS send final review packet

Status: independent final review and its affected-lane follow-up are complete with
no remaining findings. All intended code/docs/test changes are committed; quick
checks and required hooks pass. Targeted post-review local verification passed:
the OS raw regression passed all eight cases and every selected OS application
scenario passed. All five selected vpsAdmin scenarios passed (16 examples), with
the final P3 batch exiting0. The later CI-exposed WebUI locale leak was fixed,
independently reviewed and passed its focused four-script VM batch. OS CI attempt2
passed on the exact final head after attempt1's transient source-fetch failure.
Fresh vpsAdmin final-head CI is monitored but non-blocking: the
previous full run passed all compressed-send scenarios and the sole unrelated
failure is covered by the accepted focused review and VM result.

## Scope and acceptance

Final ranges and original-review provenance:

- OS final `ff3450aad138e00d3be0e8a6b875b396d54d9e66..ca3b829d5c253b68c8eae15f549fe3b6a51ae684`:
  policy `5084058d74f3971ffa921f3d71b62ce6f4254b22` is unchanged. The original
  reviewed regression `350dd914fc50e71d984289f44f22aae1fb822509`
  became `6088b482e36b4a1658a466ca0da9f691845b5f51` through the inherited
  atime-off remedy accepted in the review follow-up. The later diagnosed
  cachefile/open-path and case-order-only correction was folded into final
  regression `ca3b829d5c253b68c8eae15f549fe3b6a51ae684` and accepted directly under
  the narrow-fix rule; no additional review lane was required. Old heads remain
  review and failure provenance only.
- vpsAdmin final `99207a8dcd92f5907c52dbc99af52b30aa7ecac1..12f02d1f0b9d941212b8282ad10684cb842fbcc0`:
  consolidated policy `5629c06e68a1e03b564fb6a485ef20e55c3dd4f3`
  includes the original policy and atomic failed-secret-reload remedy; separate
  five-file integration integrity tests are in `cc494afe`; independent WebUI
  locale-fixture isolation is in `12f02d1f`. Old/intermediate/new
  history/tree equality and
  one-line disposable download receive -F refinement in owner evidence.
  All committed/clean; 33/0 focused,15/0 targeted config, lint, five Nix parse/
  rendered Ruby checks, hooks pass. New integration-test behavior received the
  affected-lane and full final-history review; unchanged original review retained.
  The WebUI delta received a separate general+architecture review with no
  findings and passed the exact four-script VM batch1/1 in3889.68s.

User authorized implementation in this conversation with "implement it".
Default compressed ZFS sends for osctl/osctld and vpsAdmin, controlled by typed
`zfs.send.compressed` boolean in each daemon's existing configuration. Explicit
false disables compression for future streams. Capture each stream's policy for
estimation/emission. Preserve existing flags, gzip behavior, receiver operations,
transaction inputs and strict transfer logs; no API/schema/protocol change.

User excluded znapzend. Standalone converter/image feature changes and shared
library default changes are excluded. Existing library options provide the seam.
The full plan and history evidence are in [design.md](design.md), with the exact
test contract in [zfs-test-plan.md](zfs-test-plan.md).

Regression name chosen by user: `zfs/send-recv`. Four source/destination ashift
pairs (9/9, 12/12, 9/12, 12/9), each compressed/uncompressed. Full and incremental
two-hop A -> B/first -> B/second, independent exact bytes/SHA256/path/size oracles
after cold reopening at every hop. Successful commands or scrub alone cannot
pass. In compressed 9->12->12, assert the LZ4 psize==lsize block shape involved
in OpenZFS #12762 before resend. Do not silently skip a non-triggering fixture.

## Repositories and evidence

- OS worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-26-compressed-zfs-send/vpsadminos`.
  Initial base: `ff3450aad138e00d3be0e8a6b875b396d54d9e66`, target `origin/staging`.
  OS policy: implementer0, first Git window. Test: implementer2, subsequent window.
  Final head: `ca3b829d5c253b68c8eae15f549fe3b6a51ae684`.
  Complete series: `5084058d74f3971ffa921f3d71b62ce6f4254b22`
  (osctld policy/config/specs/docs), then `ca3b829d5c253b68c8eae15f549fe3b6a51ae684`
  (independent ZFS regression/fixture/registration). Compare full base..head diff.
  Evidence: [os-policy-evidence.md](os-policy-evidence.md),
  [zfs-test-evidence.md](zfs-test-evidence.md).
  No obsolete iterations, migrations, dependency updates or shared library default
  changes; no prior release/deployment/external state consumer. Required hooks pass.
  OS policy focused specs: 90/0 plus 16/0 library contract specs; lint clean.
  Regression quick checks: Nix registration/parse, rendered Ruby syntax and
  TestEvaluator loads eight unskipped examples, fixture generation/update/verify
  and corruption rejection, synthetic block-parser probe, locked nixfmt/hooks.
  Post-review raw execution passed all 8/8 cases and 32 sends, including the
  required compressed 9->12->12 trigger shape, exact original-oracle checks and
  cold reads. All selected OS application scenarios also passed at this head;
  exact receipts and input identities are linked in the owner evidence.
- vpsAdmin worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-26-compressed-zfs-send/vpsadmin`.
  Initial base: `99207a8dcd92f5907c52dbc99af52b30aa7ecac1`, target `origin/master`.
  Owner implementer1. Final head `12f02d1f0b9d941212b8282ad10684cb842fbcc0`.
  Complete series is policy `5629c06e68a1e03b564fb6a485ef20e55c3dd4f3`
  followed by integrity tests `cc494afeca6757a7cafb7476271e0342e7347b1b`
  and WebUI locale isolation `12f02d1f0b9d941212b8282ad10684cb842fbcc0`.
  Full range:
  `99207a8dcd92f5907c52dbc99af52b30aa7ecac1..12f02d1f0b9d941212b8282ad10684cb842fbcc0`.
  [vpsadmin-policy-evidence.md](vpsadmin-policy-evidence.md). Focused specs 33/0,
  targeted config specs 15/0, lint, Nix/rendered-Ruby checks and mandatory hooks
  passed; worktree clean. Local backup and full-download runtime scenarios passed.
  Remote backup, rollback and incremental-download scenarios also passed in the
  P3 batch (exit0, all three component results expected_success). No migrations, pin changes,
  obsolete/fixup iterations, repeated streams or released/deployed/externally
  consumed branch state. Current remote master advanced independently to
  `991c455b1d515886642e680939fc2a5db8d39e87`. At any later explicitly authorized
  integration, a clean patch-equivalent refresh over independently verified,
  unrelated master commits may reuse this review and exact branch verification;
  require only overlap-driven checks, not another full CI run solely for the new
  SHA. Conflicts or material patch changes still trigger affected review/checks.

Owner evidence records the complete base-to-head series/diff, superseded commit
disposition, no-migration conclusion and input/dependency streams, including the
explicit no-repeated-streams conclusion. No deployment, integration or machine
reservations are part of this task.

## Completed review

Risk was high because host/node data-transfer behavior and data-integrity testing
are affected. Reviewer0 performed the independent review as retained GPT-6.1
Sol/xhigh/read-only, without overrides, fallback or nested reviewers, across all
four lanes: general, architecture/repetition, scope/proportionality and
risk/compatibility. The original report is [final-review.md](final-review.md);
the affected-lane follow-up is
[final-review-followup.md](final-review-followup.md). The later user-directed
team-wide switch to Daybreak/xhigh did not rerun or replace that completed review.
The reports explicitly conclude whole-history coherence, no migrations, no
repeated dependency/channel/generated streams, preserved documentation placement
and proportional scope.

The later test-only WebUI locale correction was reviewed separately by the same
retained reviewer under the current Daybreak/xhigh roster, using general and
architecture/repetition lanes. [That affected review](final-review-webui-locale.md)
reports no findings and explicitly extends the complete final-series/no-migrations
conclusion through `12f02d1f`; it does not replace the original full-lane review.

## Documentation and verification placement

- Daemon compression semantics/opt-out: operators, reference/how-to; OS container
  `docs/containers/send-receive.md` and `docs/containers/export-import.md`;
  vpsAdmin `docs/storage/README.md`.
- Download gzip/inner blocks/receiver compatibility: operator and client users,
  reference; vpsAdmin `docs/storage/download.md`.
- Temporary checks, exact revisions, results, rollout gates and recovery evidence:
  this session's state/evidence files, not product docs.
- Existing project entry points link these homes. Lead applies the required
  vpsFree user-facing-writing skill directly before each documentation commit.

Post-review checks use the owner-supplied command batches, input identities and
bounds recorded through dev-session-monitor. The OS raw 8/8 matrix and all
selected OS CT send/local-transfer/image scenarios passed. All five vpsAdmin
compressed-send scenarios passed at `cc494afeca6757a7cafb7476271e0342e7347b1b`;
the focused WebUI locale batch passed at final head
`12f02d1f0b9d941212b8282ad10684cb842fbcc0`.
Exact results and interrupted/
superseded run provenance remain in the linked evidence rather than being
duplicated here. Actual fleet receivers/pool features remain rollout gates, not
claims proven by local test success.
