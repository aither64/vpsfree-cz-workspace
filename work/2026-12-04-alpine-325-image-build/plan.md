# Alpine Linux 3.25 container image

## Goal and scope

Add the Alpine Linux 3.25 image build script to vpsadminos and register it in
the existing image repository configuration. Follow existing Alpine conventions.
The user explicitly directs merging after verification; the architect will
identify the owning repository and its configured default target before execution.
No production deployment or session lifecycle action is requested.

## Approach and ownership

Use retained Full team mode (delegated_4), with architect0 preparing the bounded
brief in design.md, implementer0 owning the complete implementation/check/evidence
package, and reviewer0 conducting independent final review. Other implementers
remain unassigned because this is narrow work. Lead owns acceptance, tracking
and approved integration. Do not begin long integration tests before committed
changes pass quick checks and independent review.

## Compatibility and recovery

Use an additive release entry, preserving older Alpine images and existing
interfaces. No schema, protocol, state migration or coordinated node upgrade is
expected. Confirm assumptions in the design. Revert the additive entries to
withdraw future builds; existing containers remain unchanged.

## Documentation and verification

Readers are image maintainers. Existing build/config conventions should be
sufficient unless implementation reveals a lasting constraint. Keep this run's
commands and results in state.md and linked evidence. Architect selects existing
quick checks and focused Alpine image integration verification. Publish the
feature branch, consolidate final history, obtain independent review, verify,
then fast-forward merge into the confirmed target under a short repository claim.
