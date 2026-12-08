---
lifecycle: active
---

# 2026-12-08-runner-livepatch-repurpose

## Status

- Phase: configuration implementation authorized; activation not performed.
- User direction: "okay, make the change" authorizes preparing the runner policy
  change. No explicit default-branch integration direction received.
- Container recreation is unnecessary. Proposed runner policy removes default
  labels and uses `intel-kvm`; existing Intel qualification selectors already
  support it. NixOS applies label changes by re-registering the service.
- Verified `dev-session current` and both environment identity markers match this
  session and workspace. Retained team preset: delegated.

## Phase checklist

- [x] Investigation and minimum-change recommendation.
- [ ] Implementation, if needed to carry out the selected approach.
- [ ] Quick checks and independent review, if substantive changes are prepared.
- [ ] Activation/deployment and live routing verification, if undertaken.

## Packages

| Deliverable | Owner | Acceptance | Status |
| --- | --- | --- | --- |
| Runner routing comparison and minimum repurposing steps in design.md | architect0 | Exact configuration/workflow/registration evidence; recreation decision; offline activation steps and gaps | Source-backed conclusion received; final evidence record pending |

## Next actions

- Explain configuration rebuild/activation and GitHub registration replacement.
- Delegate the small configuration package to implementer0 once architect brief
  is recorded, then quick checks and reviewer0 independent review.
- Before implementation, preserve shutdown safety: old general-runner
  registration must not accept jobs during boot and activation.

## Documentation

## Repositories

## Commands run

- `dev-session current`: exact bound slug; environment agrees.
- `dev-session team list 2026-12-08-runner-livepatch-repurpose --as-is`:
  architect0 owns design; implementer0/1 retain workspace-write access.
- Architect assignment accepted under message ID
  `6cc25554-16ce-49df-b588-5a0676ec9871`.

## Results

- No project, runner, registration or machine changes made.
- Architect traced AMD runners 4/6 using `noDefaultLabels = true` and
  `amd-livepatch`; Intel qualification uses `intel-kvm` in
  `os/livepatches/qualification.nix:86` and `livepatch.yml:450`.
- Pinned nixpkgs runner service compares label configuration, removes local
  registration on changes, and leaves the old GitHub registration for operator
  cleanup; replacement defaults to false.
- Live organization runner API returned HTTP 403. Current GitHub labels/status
  remain unverified; source configuration establishes the required mechanism.
- Lead acceptance sample: read current origin/master files
  `cluster/org.vpsadminos/int.gh-runner5/config.nix` and
  `cluster/org.vpsadminos/int.gh-runner4/config.nix` from the configuration bare
  clone. Runner5 sets only its name; runner4 explicitly removes default labels
  and sets `amd-livepatch`, confirming the reported configuration difference.

## Open questions

## Cleanup
