---
lifecycle: active
---

# confctl forward-only Git inputs

Implementation has been requested for the [first patch](plan.md#first-patch).
It covers existing GitHub cache reuse and generic HTTPS Git lock entries.

- [x] Read the feature request and confirm the failing guard in confctl.
- [x] Record the implementation sequence and verification plan.
- [ ] Implement the first patch and run focused checks.
- [ ] Complete independent review and broader verification.
- [ ] Publish and verify the feature branch.

The affected repository is `vpsfreecz/confctl`. Read-only source inspection
used upstream `master` at `a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17`, verified
with `git ls-remote --symref`. The workspace's bare clone has an older local
`master`; its `origin/master` tracked the inspected upstream head. Nix 2.35.6
fetcher source provided the reference Git, native forge and tarball conventions.
The existing `docs/flake-inputs.md` is the proposed documentation
home for the implemented behavior.

The retained architect's assignment repeatedly timed out in the team runtime.
The same message ID was retried, and the recipient conversation had no
assignment. The lead completed the plan directly without changing the team.

The first patch preserves GitHub resolution and its mirror cache key and
adds generic HTTPS Git lock entries through the same ancestry checker. The
plan keeps broader transport, native forge and verified archive coverage in
independently deliverable follow-ups. Actual Nix output and cache reuse remain
acceptance checks for the implementation.
