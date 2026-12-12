# 2026-10-17-team-delegation-acceptance

## Goal

Perform the user-authorized live acceptance smoke for the deployed team-delegation
feature. This is a new isolated Full-team acceptance session; do not change any
preexisting session, roster or saved prompt. Do not create a feature branch or
edit application code. Leave this acceptance session open after reporting.

Read AGENTS.md and routed session/documentation/lifecycle instructions, verify
this conversation's own session identity, then inspect its same-session roster
with dev-session team list <verified-slug> --as-is. Confirm architect0,
implementer0, implementer1 and reviewer0 exist with their installed saved model,
effort and access. Verify this session selected the newly deployed Full team.

Assign two independent bounded read-only acceptance tasks through the supported
dev-session team assign <verified-slug> --as-is --to ADDRESS --message-stdin:
- implementer0: verify the installed managed Full-team selection contains both
  numbered implementers and report its saved roster identity/model/effort/access.
- implementer1: independently verify its own member address and saved settings
  and inspect the installed catalog's new-team-only counts and unchanged smaller
  presets. Report observed facts and any mismatch.

Each task is a read-only acceptance check, not substantive implementation. It
may write its own short report only under this new session's tracking directory.
Give each member the applicable instruction paths and require it to verify its
own session identity before acting. Do not delegate substantive design or add,
remove, reconfigure, archive, delete or stop any member/session. Avoid long tests.
No coordinator or deployment mutation is part of this smoke.

Collect both independently completed assignment results and their native receipt
or message identities. Write acceptance.md under this new session with the
selected catalog/package identity, roster, assignments, actual results, and any
gap. Register it with dev-session artifact add. Report its stable URL and finish
with the required compact phase/completed/remaining/risks/next-action checklist.
Preserve saved prompts/settings and do not integrate any default branch.

Also write acceptance.json under this acceptance session, with schema: 1,
result: "passed" only after both members actually finish their assignments,
selected package/catalog digest, complete saved roster identities/settings, and
an assignments array containing each member's address, actual native thread and
assignment receipt identifiers, completion/result and report path. Keep raw
assignment receipts and the two independent member reports as local evidence.
Delivery or enqueue acknowledgement alone is not assignment completion. Register
both acceptance.md and acceptance.json. This acceptance was requested by the
2026-10-17-team-delegation initiative and must not mutate that initiative's
records or reservation; its managed lead collects your final report.

## Affected repositories

None. Installed package and this acceptance session are inspected read-only.

## Approach

Verify thread/environment identity; snapshot saved Full-team roster and installed catalog; assign two independent checks via supported native assignment CLI; require each final completion; reconcile raw receipts/native turn evidence and reports into registered Markdown/JSON artifacts.

## Decisions

Preserve every saved prompt, model, effort, access and native identity. Architect and reviewer have no assignments: routine acceptance evidence needs neither substantive design nor mandatory final change review. No feature branch, application edit, commit, default-branch integration, coordinator reservation or deployment mutation is planned. Leave this session active/open.

## Compatibility and deployment

Check newly selected installed Full-team count and retained saved settings; observe smaller presets without mutating or inspecting preexisting sessions. No persistent application format, schema, API or deployment change; historical preservation is limited to saved settings equality before/after this smoke.

## Documentation

Audience: requesting initiative managed lead. Destinations: acceptance.md, acceptance.json, independent implementer reports and raw receipts in this session only. Register both acceptance artifacts.

## Testing plan

Bounded read-only acceptance only; no long tests. implementer0 owns managed selection/complete roster check. implementer1 independently owns its settings and installed catalog counts/smaller presets check. Both require actual assignment final completion and native identities. Lead checks selected package/catalog identity, unchanged saved settings, JSON/report consistency and artifact registration.

## Authorized reporting fallback follow-up

Supervising user requested two actual retained-member CLI return reports, sent independently by implementer0 and implementer1 after native identity verification. Lead must not execute member commands or impersonate members. Preserve original reports/receipts. Keep exact command/text/options and fresh stable message IDs; uncertain retries reuse identical content/options/ID only. Acceptance requires raw member report receipts, matching lead-side receipt evidence and native member task_complete records. Record separately in reporting-fallback.md/json, linking from acceptance.md/json. A successful CLI fallback does not certify automatic report_to_lead availability. Source/master feature docs, settings, prompts, other sessions, deployment, reservations and lifecycle remain out of scope; leave session open.

## Post-cutover host reporting acceptance

Owning deployment lead authorized retained implementer0 and implementer1 to independently call bound report_to_lead twice each, using exact supplied message/message_id inputs. Actual member threads execute calls; no CLI fallback, impersonation, permission expansion or automatic turn forwarding. Acceptance requires both task_complete records, matching returned/host receipts and exactly one native lead UserMessage per actual receipt client_id plus sender. Delivery alone is insufficient. Evidence lives in reporting-tool.md/json and evidence/reporting-tool/, preserving previous records. Completed successfully; no application, settings, roster, deployment/reservation or lifecycle changes authorized or performed.
