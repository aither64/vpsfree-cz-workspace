# Export-interface read remediation review

Use mandatory-change-review with your assigned architecture or risk lane,
gpt-6-astra/xhigh, fresh context, read-only. No nested agents, edits, CI or long
tests. Read workspace and repository AGENTS and applicable routed procedures.

Review vpsAdmin039ee3b6f52f9f51a0136e79691b07bf8a7132a4 to
5eb8e9bb64b64527de49cb1caed5988e61be0b84 at
/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-09-09-ip-release-mechanism/vpsadmin.
These commits were rewritten into the existing three API/WebUI/docs commits
82532d70c/c6a10d02b/5eb8e9bb6; compare trees for the bounded remediation.
The first11 feature patches are unchanged. See review-purpose-packet.md for
the overall accepted plan and review-purpose-results.md for initial findings.

Initial general review had no findings. Architecture, risk and scope identified
that any-purpose networks can contain exports without VPSes, breaking association
serialization and PHP null-resource access. This review must assess the resulting
read boundary, not merely confirm that a guard was added.

Changes: NetworkInterface.Show allows admins or the owning VPS/export user;
Index and Update remain VPS-only. IpAddress.Show uses a separate association
scope only for inner associations: existing IP visibility OR ownership through
an export. HostIpAddress already lets the export owner list its hosts even if
its allocation is unowned; that parent metadata must resolve for existing views.
Direct IpAddress Index/Show rules remain unchanged. Member IP/host Index permits
includes metadata, previously discarded by its input whitelist. Nested Show
permissions still control each expanded reference.

PHP checks vps_id before lazy VPS resolution and omits VPS operations for export
interfaces. Route detail and PTR forms reached from these lists also handle the
absent VPS. Added API scope/expansion and browser owned/unowned export fixtures.
API read changes stay with purpose filtering because its WebUI consumers request
these nested address details; the expanded results must be usable under the
existing API client. No generalized framework or new mutation surface.

Quick evidence: first full NetworkInterface run35 examples,34 passed and one
failed because includes was stripped for members (seed17810). All5 final export
cases pass after the fix (seed12105,1m17s); covers the failed case plus the later
unowned-allocation association case. PHP96/398, Ruby lint, JS syntax and all
commit hooks passed. No local VM integration yet. Expected next test is
webui#networking-dns. Tests use HaveAPI0.29.8 and PHP client0.29.6.

Ownership/quota/assignment writers, campaigns, schema, notifications and lifecycle
are unchanged. Recheck privacy and direct-versus-associated access. No production
or cluster mutation is part of review. Current review campaign1 has already
released all five addresses in chain23; preserve it during later deployment.

Docs/ip-locking.md describes the final read boundary; the initial documentation
reorganization and its upgrade/recovery invariants have already passed all lanes.
The KB contract only refreshes its five exact provider references, retaining the
OS6bdf458 override and existing content/captures. Final pin/check is recorded in
state before review acceptance; do not perform captures or publishing.
