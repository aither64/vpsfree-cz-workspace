# 2026-12-19-osctl-abused-continued

## Goal

Continue the compatibility transition from `osctl-oomd` to `osctl-abused`.
Preserve memory-pressure handling and qualify separate node-local network
pressure handling driven by the same Top stream.

## Affected repositories

`vpsadminos` owns Top, daemon behavior, and the upstream defaults. `vpsadmin`
owns the relay, incident persistence, API and PHP presentation. The Go, Rust,
and TypeScript clients and `vpsadmin-webui` consume the API contract. The site
configuration checkout is present, but no pin or activation change is in scope.

## Approach

- P1: preserve and verify Top's data contract and replay input.
- P3: settle the OS daemon's signal and listener lifecycle before relying on
  local recovery behavior. See [shutdown design](design.md).
- P2: preserve OOM behavior and compatibility during the service transition;
  qualify upstream defaults rather than introducing a site-specific enablement.
- P4: qualify the relay, journal and API on isolated inputs, then produce a
  reproducible schema export from the clean committed backend.
- P5: use that exact export for client synchronization and verify operator and
  member-facing presentation. Preserve the existing notices and links until
  replacements are verified.

## Decisions

Exclusive project index order is P1 → P3 → P2 on vpsAdminOS and P4 → P5 on
vpsAdmin. Restrict changes to owned paths and preserve inherited local edits.
Keep injected shutdown qualification separate from lifecycle fencing, durable
capacity, registration, issuance, consumption and activation. ACK is default-off.

## Compatibility and deployment

Use the existing Ruby CLI termination status and keep the predecessor's OOM
behavior. Check old and new API/client combinations and gate new reads on
backend capability. Establish upgrade, rollback and data-retention behavior
before drawing any deployment conclusion. Integration, activation, deployment
and publication require separate authorization; none is released here.

## Documentation

Maintain supported OS and backend behavior in the owning projects. Check
both languages and the actual rendered notices and local member documentation.
Keep release evidence in session records; do not publish member documentation.

## Testing plan

Begin with small, isolated source-bound regressions. For P3, test actual child
signals, bound socket ownership and teardown outcomes. For P4, start at the
predecessor schema in a disposable database and check upgrade, downgrade and
schema agreement. Keep separate evidence for the clean export and client/wire
checks. Once intended changes are committed and quick checks pass, obtain an
independent whole-range and migration review before longer integration tests.
