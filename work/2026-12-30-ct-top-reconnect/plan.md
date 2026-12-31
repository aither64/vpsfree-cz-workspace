# osctl ct top: daemon restart survival

## Goal and scope

User approved implementation on 2026-12-30 at 10:40:39Z: "ok, acceptable. proceed with implementation". This authorizes feature implementation, tests, review and feature publication, not default-branch integration or deployment.
User reinforced continuation on2026-12-30 at20:46:14Z: "continue working, you shouldn't stop until the feature is finished". Continue correction, checks/review and required VM/usability validation through completion within approved scope, not a stop at intermediate diagnosis. This does not authorize default-branch integration/deployment.

Keep ct top usable across osctld restarts: retain known containers, continue safe local monitoring, gently show reconnect/countdown, reconcile after daemon readiness without treating incomplete pool import as authoritative absence. All three node load averages must remain visible and update throughout recovery.

## Affected repositories

- vpsadminos: osctl interactive top recovery, adjacent specs and restart integration-test coverage, CLI documentation/man.
- Workspace records: plan/state/design and linked evidence. Use an isolated registered vpsadminos worktree/feature branch, no default branch changes.

## Approach and ownership

See [design.md](design.md) for source-grounded invariants and interfaces. Architect0 owns design/release and consequential clarification. Implementer0 owns the complete coupled application/spec/docs/check preparation/execution/commit/evidence/fixes package, including fresh baseline/worktree setup. Other implementers remain available but no artificial parallel split of coupled model/monitor/TUI changes. Lead owns scope, approvals, acceptance, tracking, review invocation and user-facing writing. Reviewer0 independently reviews committed intended changes after quick checks and before long integration tests.

## Decisions and constraints

- Client-only interactive recovery, no daemon protocol or persisted-format change.
- Preserve intentional JSON fail-closed behavior.
- Require explicit daemon initialized status plus relevant active stable pool before pruning managed absences. Retain unresolved pools; no elapsed-time readiness heuristic.
- Keep proven local metrics running with trustworthy runtime identity; uncertain values stay unknown, reset rate baselines on gaps/reboot/rejoin.
- User correction: node loadavg must remain visible. Put compact status in spare title cells or existing blank row between Containers summary and table; never replace metrics. Use extra row only if normal spacer cannot be used.
- Bounded cancellable connection attempts, responsive quit and per-second countdown even on pause/slow sampling. Discard old-connection results; reconcile via subscription acknowledgement then validated inventories and dirty-record rereads.

## Compatibility and deployment

Old clients unchanged; new client must fail conservatively on unavailable daemon readiness/pool-state fields. No daemon rollout, schema, persisted data migration or coordinated node update required. Publish feature branch over SSH after fetch/baseline review; no merge or deployment without separate explicit direction.

## Documentation

Readers: CLI users and maintainers. Supported behavior/relaunch guidance belongs in existing `docs/containers/administration.md` and `osctl/man/man8/osctl.8.md`; current intent and exact verification/revision evidence remain here. Main-agent writing pass applies to user-facing prose before commit. No generic overview backfill or new documentation subsystem.

## Verification sequence

1. Implement all intended source/spec/docs/integration-test changes under sufficient architect brief.
2. Run focused quick osctl top specs, syntax/lint/mandatory hooks in repository environment; all intended changes committed, history consolidated.
3. Lead accepts exact base/head/files/check evidence, captures portal comparison and assigns mandatory independent final review to retained reviewer0; include complete history, no-migration conclusion and documentation routing.
4. Return findings to implementer0; independent reviewer confirms applicable fixes under narrow-fix rule.
5. Long/uncertain integration via monitor skill only after review. Cover PTY restart survival, delayed/failed imports, CT stop/reboot/change during downtime, restart mid-sync and unchanged JSON behavior. Preserve node loadavg/countdown/layout under narrow and wide terminals. Stop unexpected local kernel builds; diagnose missing cache instead.
6. Publish and verify exact feature head; report limits/readiness, retain active session awaiting any separately requested merge/deploy.

## Added milestone: interactive development cluster

User2026-12-31T13:34:11Z: "i'll need to see this in a vpsadminos dev cluster. single node, provision it with 10 containers";13:34:19Z: "alpine or something small". This authorizes a session-owned development cluster and ten lightweight running containers for hands-on feature inspection, not a feature merge or production deployment. Prefer Alpine and bridge networking; record any proven unavailable prerequisite before selecting a supported alternative.

Keep accepted published head `ee309daa82ec4e3a3a783c562c4ebb1582a0d778` unchanged. Architect0 releases the bounded deployment brief in design.md; implementer0 owns complete cluster preparation/provision/check/evidence/fixes package (DEV-7). Lead retains approval interpretation, resource ownership and submission/activation drivers. Read-only preflight first: installed workflow, existing cluster/ownership, resources/network, source/config/cache and image identity. No unrelated cluster reset/delete or unexpected local kernel build. Long build/boot operations follow monitor skill; prepare recoverable access and concise user commands. Acceptance is one usable dev node, exact feature source, ten running lightweight CTs visible to ct top and user access. Deployment usability is a new milestone, not a repeat of unchanged green feature checks.

Milestone accepted2026-12-31T14:11Z: one bridged dev-os1 at172.16.106.71, exact ee309daa installed source, ten running Alpine3.25 minimal CTs, spaced PID/health samples and real140x30 PTY/clean-q. DEV-7done; leave live resources up. Completion/access/recovery evidence in [demo/result.md](demo/result.md). Staging merge/production deployment remain unapproved. No substantive application/configuration deliverable changed; this follow-up is operations and evidence, not a new automatic product-review trigger.
