# Exact-native five-case result: FAILED at fixture setup

One lead-authorized run, after reviewer0's no-findings
[fixture review](native-terminal-sleep-review-report.md). Runtime
`b82c0ebb0eabfa40894094a887ecc1d9cf3eef94`, tree
`2dedcd6a8c923af85d7c5c30e41cae940c3a1020`, clean before/after.
Fixture SHA256 `134d9ad52f82c6b362cd754bf7c3396688928fda90d0d07f5a89146e3f4fffe5`.
Actual command exited1 naturally in16.182343s; Go package8.018s.

| Leaf case | Actual outcome |
| --- | --- |
| code_mode/strict=absent, sleep positive | FAIL, upload-storage setup |
| code_mode_only/strict=absent | FAIL, upload-storage setup |
| code_mode_only/strict=false, observer loss | FAIL, upload-storage setup |
| code_mode_only/strict=true | PASS, strict policy refusal |
| other-effect/code_mode/strict=absent | FAIL, upload-storage setup |

Every failed case reports exactly `upload storage must be an absolute private
path outside the workspace`. All five ran; four stop before retained-owner,
sleep membership, genuine other-effect or drain proof. Strict policy refusal is
the only passing behavior. No five-case maintenance acceptance, native sleep or
webSearch wire equivalence, graceful drain or deployment readiness is established.
No source diagnosis/fix/retry was performed during this run package.

## Command, source and ownership

Fresh native utility `/root/native_five_b82_acceptance`, retained catalog
gpt-6-luna/low/full_access/never, owned attached execution and handle. Its first
handoff checked an undeclared prefix.fixture copy and stopped BEFORE launching
anything. Parent corrected that setup instruction to the actual repository file;
there was exactly ONE runner/native-suite invocation, with no overwritten record.
The initial setup failure exists in utility messages and lead report
ef62e9a8-467c-4bbb-9608-c3e6eb53b348, not a fabricated native exit status.

Exact command and upfront capture files:
`/tmp/workspace-maintenance-native-five-b82c0ebb-6a97ef7f93d2.{sh,runner.py,log,source,owner,status,elapsed}`.
The script runs repo Nix and ordinary whole
`go -C portal test -mod=readonly -tags=live_switch_integration ./cmd/workspace-portal -run '^TestNativeWorkspaceMaintenanceDirectWait$' -count=1 -v`.
The unsanitized utility identity was checked before child-only DEV_SESSION_*
scrub, TMPDIR=/tmp and absent provider setup. Source records bind exact head/tree,
fixture and five pin hashes, full lock graph, command and native identity.

Actual native log confirms raw path
`/nix/store/16f481b2zzvyvr2ycw51sm51b3f0508f-codex-0.164.0/bin/codex`, realpath
`/nix/store/16f481b2zzvyvr2ycw51sm51b3f0508f-codex-0.164.0/libexec/codex/bin/codex`,
version `codex-cli 0.164.0`, SHA256
`d2af1cd0ea4187d413c237e80204e94ffcd5c7d8142840a662156b89750f54ae`.
Log SHA256 `36b9c5b1328cb8a0f867357d5004b4f7baf8906a9e9726c625ad7d324fbcba7b`.
Ignored Nix SQLite-cache busy and renamed-system warnings did not prevent tests;
no kernel build occurred. No current source/package closure build is claimed.

Parent reconciliation is separately retained at the same prefix
`.reconciliation.json`: all recorded PID+start identities gone; every owned PGID
and wrapper SID350555 has zero remaining processes; commandPID350689 and all
observed test/helper/native groups exited. Four sampled private /tmp/wmn-* roots,
known socket paths and matching /proc/net/unix rows are absent. The short-lived
strict-case root was not captured by the1s sampler; normal fixture cleanup and
zero owned session/group survivors are recorded without inventing its path.
No parent/watcher signals or cancellation. Normal failure cleanup is not accepted
as graceful-drain proof. No live workspace/profile/systemd/lifecycle effect.

Lead received result/reconciliation as6650ed4d-3d8e-420a-a746-a13f59df96b1 and now
assigned only a narrow fixture upload-topology diagnosis/fix. Native rerun and
VM remain HELD. Deployment withdrawn; integration unapproved; session open.
All prior failed receipts remain unchanged.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-28-workspace-deploy-speed/
