# Recovered completion and cached-target acceptance review

Independent final review of new production boundary d3c5630 and harness delta,
all four lanes under mandatory-change-review, with whole-runtime history.
Read workspace/repository AGENTS and applicable guidance. Read-only; no edits,
nested agents or long tests. Same native CLI reviewer retains Astra/xhigh.

Worktree: worktrees/2026-10-17-archive-worker-authorization/dev-workspace.
Complete range 27ffc685e2c8de02ebb689f6cecc2e7137f28e49..d3c5630.
Series: a54100f auth dispatch; 22f787d test/CI gate; 53ee02b queued-unit state;
d3c5630 distinct pre-existing recovered-completion admission defect.
Range-diff b3b9329->current proves dispatch/queued corrections unchanged,
only bounded target-observation/diagnostic amendments in owning test commit,
plus completed-receipt production correction. No obsolete approaches, migrations,
transitional formats or repeated runtime pins. Consumer pins still b3b9329:
previous final review remains its actual range, final refresh deferred until gate
settles. Nothing deployed, merged, released or externally consumed.

Evidence: VM6 b3b9329 archived successfully, then test asserted cached target
was archived before display publication caught up. docs/workspace-portal.md
Browser lifecycle confirmation and recovery explicitly documents cache-only GET;
TestFastLifecycleRefreshSkipsFailedAndCompletedReceiptsAndTargetReads preserves
old target in fast passes. Gate retains strict terminal check and waits separately
up to 60s for same receipt's complete+archived target; all file/index checks stay.
Browser rejected POST diagnostics now include response text (only non-202).

CI 39063367875 passed dirty roundtrip and portal restart/interruption/retry;
then recovery Retry archived, but revive POST got 409. Source unconditionally
blocked JournalExpected even for complete old receipt with no pending journal.
New direct admission regression confirms exact 409 error on original condition.
Fix bypasses only historical flag for complete receipt; fresh pending journal
and failed/paused missing-journal receipts still block. Fresh target validation
and generation guards unchanged. No receipt rewrite, new schema or bypass.
Quick Go group passes 0.512s including new positive/negative cases, archive
worker and persisted retry options; Node/Nix syntax/gofmt/whitespace pass.
Focused host tests explicitly set absent DEV_WORKSPACES_CODEX_PROVIDERS to avoid
loading host provider catalog into blank-name fixture; Nix build already isolated.

Docs: recovery guide completed historical journal evidence paragraph; session
design.md/verification.md retain rollout/incident details. Compatibility: old
readers still read formats but keep refusal until upgraded; no coordinated fleet
change. Owner generic runtime; workspace nested runtime and config channel remain
consumers. No master approval. Plan remains focused repairs plus real gate.
Review correctness, incomplete-journal fences, cached-test synchronization and
history/migrations; independently reject if observed CI root cause requires more
evidence. Do not claim VM7 acceptance before it runs. Report severities and
lane conclusions, explicit complete-history/migration/update-stream assessment.
