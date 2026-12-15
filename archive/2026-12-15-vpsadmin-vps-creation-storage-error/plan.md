# 2026-12-15-vpsadmin-vps-creation-storage-error

## Goal

Implement and verify a focused vpsAdmin fix so VPS creation returns a clear, actionable error when no eligible storage pool can accept the requested allocation. The user saw “VPS creation failed” with only “A server error occurred” at vpsadmin.vpsfree.cz. They explicitly requested this development session with the Full team, four implementers and codex-lb. The earlier untracked log lookup is complete.

The 2026-12-15 18:10:05 CET API failure was “no suitable pool available on node2.stg for 327680 MiB”. ZFS metrics indicate about 91% usage and 96.4% projected usage after 320 GiB, over the 95% limit despite enough raw available space. The deployed vpsAdmin revision 527fb78ef65121524da11dcdf68f617ececc10ab raised at api/models/pool.rb:81 in Pool.take_by_node!, called by api/models/transaction_chains/vps/create.rb:31 and the VPS creation operation. See the handled errors in api/lib/vpsadmin/api/resources/vps.rb. Use current upstream for the fix and synthetic data for reproduction.

Have the API report this expected refusal through its normal error handling and verify the WebUI shows it through the existing failure feedback. Explain what could not be allocated and what the caller can do given their actual options. Follow the established localization and writing conventions. Keep messages accurate for other causes of pool ineligibility and avoid exposing internal details. Preserve allocation rules, permissions, rollback and successful creation. Keep unexpected exceptions distinct. Cover the reported rejection with regression tests and verify no partial creation or queued work. Check explicit node selection and automatic placement as relevant. Keep the scope narrow.

Follow workspace and repository instructions, including initial plan and state, team delegation, applicable quick checks, independent review, feature branch publication and verification. Report the resulting message, evidence, branch and any remaining blockers in this session. No default branch integration or deployment is authorized.

## Affected repositories

- `vpsadmin`. Start from the current upstream default branch. The API owns
  the refusal and the WebUI already has creation failure feedback.
- `vpsfree-cz-configuration`. After feature verification, update the existing
  `vpsadmin` channel to the integrated vpsAdmin revision.

## Approach

- Have the architect confirm the live allocation paths, API error contract,
  caller controls and WebUI message path against current upstream. Release only
  independent work with settled interfaces.
- Handle the expected storage refusal at the creation boundary. Leave
  allocation, authorization, successful creation and unexpected errors intact.
- Verify with synthetic data. Keep the scope to the necessary API and
  localization changes plus targeted regression coverage.
- Use a typed storage refusal and the existing action error envelope. Maintain
  the legacy no-node outcome for callers without create permission and for
  ordinary placement failures that have no matching node.

## Decisions

- Full team with four retained implementers. Assign work according to the
  architect's package boundaries and avoid duplicating verification.
- Publish a feature branch after quick checks and independent review. The
  follow-up message after publication explicitly authorizes conditional default
  branch integration in both repositories. Prepare the downstream environment
  during CI and update the pin after source integration. No deployment.
  The user's wording was “okay, good enough. when verified, update channel
  vpsadmin in vpsfree-cz-configuration and merge it all.”

## Compatibility and deployment

- Target the existing application error envelope and WebUI feedback. Expect no
  migration, data conversion, daemon protocol or staged deployment dependency.
  Confirm API schema and generated-client impact against the final diff.
- Use the configuration repository's existing channel tooling once vpsAdmin
  `master` contains the verified fix. Check the generated lock change and pin
  resolution in the affected configuration. Default branch integration does
  not activate the configuration.

## Documentation

- Record design, review and test evidence in this session for vpsAdmin
  maintainers. Assess the KB workflow for the changed failure text and keep
  incident-specific evidence out of product documentation and fixtures.

## Testing plan

- Test a request for 320 GiB with synthetic raw space sufficient for the
  request and projected usage above the pool limit. Check explicit and automatic
  placement outcomes, caller-specific next actions, absence of persisted
  partial creation or queued work, and preservation of unexpected errors and
  successful creation.
- Run repository quick checks and independent whole-branch review. Exercise
  the existing WebUI failure feedback with the Czech member scenario in
  `webui#vps-user-core` on feature-branch CI. The real API specs cover both
  explicit and automatic placement, including the English and Czech messages.
