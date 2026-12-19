---
lifecycle: active
---

# vpsAdminOS stable kernel 6.12.123

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-19-stable-kernel-update/

## Status

- [x] Scope and conditional merge approval recorded in [plan.md](plan.md).
- [ ] Design and upstream/downstream provenance.
- [ ] Source and OS candidate; quick checks.
- [ ] Independent final review.
- [ ] Product qualification and exact Linux source publication proof.
- [ ] Fast-forward vpsAdminOS `staging` and prove remote inclusion.
- Deployment: outside scope.

vpsAdminOS origin default was verified as `staging` at
`f3f47a6fb74ac453e390240d8c70af6493448ee8` before implementation. No matching
6.12.123 ref was returned by the downstream Linux branch lookup. Architect owns
confirmation of the upstream tag, predecessor and complete downstream scope.

| Package | Owner | Status | Next dependency |
| --- | --- | --- | --- |
| Design and verification brief | architect0 | Assigned | Confirm tag, stable baseline, source scope, and checks |
| Source and OS update | Unassigned | Waiting on sufficient brief | Fresh roster/access and registered worktrees |

Legacy `dev-session team list` returns HTTP 409 for this native Snajpagent
session. Use the same-session Team room bound by the runtime for communications.
No source edits, builds, or integration have started.
