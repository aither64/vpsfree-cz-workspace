# Build data retention instructions

## Goal and scope

Require sessions to protect needed Nix outputs from aitherdev's regular garbage
collection and remove session-owned temporary data once it is no longer needed.
Update this workspace's agent instructions only; no runtime, host configuration,
automated cleanup, existing-data sweep, deployment or lifecycle action.

## Approach and documentation

The architect owns a bounded design brief in [design.md](design.md). One
implementer will update the canonical retention/verification guidance and its
entry-point links on an isolated workspace feature branch. Readers are agents
building and checking workspace projects. Keep the substantive guidance in the
existing relevant workspace procedures, with short pointers where needed.

## Compatibility and deployment

No schema, protocol, package or input changes. Preserve existing ownership,
recovery and lifecycle boundaries. Feature integration requires separate user
approval for workspace master; publishing the feature branch is authorized.

## Checks and review

Check the documentation diff, links/anchors and command semantics; do not build
unrelated software for an instruction-only change. Commit all intended changes,
pass quick checks, then use the retained independent reviewer for whole-branch
history, documentation placement and correctness review. No migrations expected.
