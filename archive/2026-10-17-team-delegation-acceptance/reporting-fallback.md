# Member-to-lead CLI reporting fallback

**Result: blocked.** Both actual retained implementers completed their assigned follow-ups, verified native identity and attempted the requested CLI report once. Both commands exited 1 with `Errno::EROFS` opening `/home/aither/.local/state/dev-workspaces/transition.lock`. Raw stdout was empty: **no report receipt IDs were returned**. No retries, lead impersonation or access changes occurred.

The original independent assignment checks remain passed. CLI return delivery was not verified. Automatic `report_to_lead` is still unavailable, and full automatic reporting remains an acceptance limitation.

Selected package: `/nix/store/061hnss1j8iawsnn1lqx0lqnxgblggzk-dev-workspace-0.2.0`; catalog `bd3278a2715ea7377f94f9a2ef011b9c7cf0897994477222aa8f9760b7f59146`; team `ab97e3bbb5565c5fa90ffd3ac9b3d404bca2c97d1f8424cdeab1b4418897646b`. The same saved roster, including full instructions/settings/revision 22, is exactly unchanged before/after.

The selected installed guide was read (Direct Codex thread teams and Installed team policy), as was live CLI help. The guide describes bound reporting/stdin/stable retries but contains no explicit CLI fallback example; help exposes `--from` and `--message-id`, but omits `--message-stdin`. Actual command/evidence identities are preserved in the [JSON](reporting-fallback.json). Shared master feature docs were left unchanged as requested.

| Member | Native follow-up turn | Stable report message ID | Report receipt IDs |
| --- | --- | --- | --- |
| implementer0 | `01a14b43-b0e1-7890-baf4-83141f46f9c7` | `dc0de843-f3fe-40b0-9cc0-84fa9748e47d` | none returned |
| implementer1 | `01a14b43-b8f3-7be3-b11c-ea05a723e27a` | `87563da8-ee96-4c08-bc31-18c0ea140fc4` | none returned |

Both actual native `task_complete` records are retained. Lead transcript inspection after their completion found zero user messages matching either exact prepared report text; [lead-side inspection](evidence/reporting-fallback/lead-side-receipt-inspection.json) records this snapshot limitation. No positive lead receipt was fabricated.

Independent evidence:

- implementer0: [report](evidence/reporting-fallback/implementer0-report.md), [manifest](evidence/reporting-fallback/implementer0-submission-manifest.json), [stdout / raw receipt capture](evidence/reporting-fallback/implementer0-command.stdout), [stderr](evidence/reporting-fallback/implementer0-command.stderr), [exit status](evidence/reporting-fallback/implementer0-command.exit.json), [assignment receipt](evidence/reporting-fallback/implementer0-followup-assignment-receipt.json), [native completion](evidence/reporting-fallback/implementer0-native-completion.json). Assignment receipt client user message `841f012e-17f1-44f9-90f0-a10a49edcd82`.
- implementer1: [report](evidence/reporting-fallback/implementer1-report.md), [manifest](evidence/reporting-fallback/implementer1-submission-manifest.json), [stdout / raw receipt capture](evidence/reporting-fallback/implementer1-command.stdout.txt), [stderr](evidence/reporting-fallback/implementer1-command.stderr.txt), [exit status](evidence/reporting-fallback/implementer1-exit-status.json), [assignment receipt](evidence/reporting-fallback/implementer1-followup-assignment-receipt.json), [native completion](evidence/reporting-fallback/implementer1-native-completion.json). Assignment receipt client user message `eca51f85-e418-423b-af6d-7aa0f26e0ffa`.

Original [acceptance.md](acceptance.md), [acceptance.json](acceptance.json), member reports and original receipts remain byte-for-byte unchanged; this separately registered follow-up supersedes the earlier status for the reporting-fallback check. [Original hashes](evidence/reporting-fallback/original-evidence-hashes.json).

All source, roster/settings/saved prompts, deployments, reservations and lifecycle were preserved. No merge or other-session mutation occurred. Session remains active/open.

Phase: follow-up evidence complete, reporting acceptance blocked. Next action: deployment lead reads local evidence/native completions and continues supervision. No repair or alternate send was attempted.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-17-team-delegation-acceptance/)
