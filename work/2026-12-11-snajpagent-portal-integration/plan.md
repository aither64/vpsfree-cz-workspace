# 2026-12-11-snajpagent-portal-integration

## Goal

I'd like you to create an implementation plan to add snajpagent (https://github.com/snajpa/snajpagent) as a backend into the workspace portal.

- it's ok if sessions will be usable only through the portal, I don't need to access the same sessions through CLI
- it must be integrated into all the important portal functions
- snajpagent workers can communicate with each other over IRC. see how that could be used/integrated
- we need to support provider switching
- I especially wish to use snajpagent's /fallback mechanism, configure it to my codex subscription and with the daybreak flag on
- we can modify snajpagent's source if needed, i.e. we can have our own fork and upstream our changes if it will make sense
- support also goals as being implemented by session 2026-12-10-codex-goals-support
- i'm not sure what the story is regarding authentication -- i'm using codex subscription and a custom codex-lb instance. both must work.

So investigate ways snajpagent could be integrated. Should there be something unclear, feel free to ask.

## Affected repositories

- [snajpagent](https://github.com/snajpa/snajpagent) for its managed worker
  contract and any upstream changes required to expose it.
- [dev-workspace](https://github.com/aither64/dev-workspace) for the portal,
  session runtime, adapter registration, and lifecycle integration.
- [codex-web](https://github.com/aither64/codex-web) if shared conversation or
  goals contracts need extension. Confirm the boundary against the goals work.
- The site workspace for package selection and local provider and IRC profile
  configuration. Determine whether host configuration changes are required.

## Approach

[Implementation and verification plan](design.md) maps current portal operations
and the goals contract to snajpagent's native Semantic View protocol. Start
with a supervised owner and a fake provider. Follow with the native capability
gaps, shared portal workflows, opt-in team IRC, and a single-workspace pilot.

## Decisions

- A snajpagent conversation may be portal-only. Provider switching is required
  within a snajpagent conversation.
- Treat direct Codex subscription and custom codex-lb as distinct provider
  profiles. Verify native `/fallback` with the subscription and Daybreak.
- Managed fallback covers eligible provider availability failures. Provider
  safety decisions stay terminal. Account and model entitlements are verified
  during an authorized pilot.
- This initiative currently requests planning. Forking, package changes,
  provider account use, and IRC traffic belong to implementation and validation.

## Compatibility and deployment

Keep existing session bindings compatible. Record snajpagent session identity
separately from owner incarnation and retain native history through archive and
revive. Select a package through the workspace user profile and keep a
compatible package available for any retained snajpagent sessions on rollback.

## Documentation

Keep the design and implementation order in the initiative. Implementation can
add the backend contract and supported workflow to the owning repository, with
site-specific configuration recorded beside its eventual configuration.

## Testing plan

Use deterministic worker and protocol tests, shared portal consumer and browser
tests, lifecycle and rollback fixtures, then pilot probes for authentication,
codex-lb compatibility and Daybreak entitlement.
