# Review packet for confctl HTTPS Git ancestry

The [implementation plan](plan.md#generic-git-sources) and [session state](state.md)
record the requested first patch. The user approved implementing generic HTTPS
Git lock entries through the existing ancestry checker while keeping the
GitHub source path and its cache key.

The affected repository is `vpsfreecz/confctl`. The branch is
`2026-12-15-generic-forward-only` in
`worktrees/2026-12-15-generic-forward-only/confctl`. The base is
`a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17`, taken from upstream `master`.
The complete branch series is one commit, `d1be59033020efbe823531d6bac5b7a7fba1bbee`
(`Support HTTPS Git inputs in forward-only updates`). The final diff is
`git diff a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17..d1be59033020efbe823531d6bac5b7a7fba1bbee`
in that worktree. There are no superseded commits.

## Review criteria

- Accept a forward update for an unchanged HTTPS repository with an immutable
  Git commit. GitHub keeps its current URL spelling and mirror cache reuse.
- Use the locked source identity. Keep fetcher, URL, ref and extraction
  attributes stable. Allow revision-dependent metadata to advance with the
  revision. Missing history, invalid input and unsupported sources produce
  evidence errors. Reject a known divergence, source change or same-revision
  metadata change.
- A behind-only guarded attempt is skipped. The same candidate fails strict
  `check-update`. A hard failure leaves the checkout and any earlier temporary
  work uninstalled. Keep all existing root, channel, machine and transitive
  selection rules.
- Use the locked Git URL for history and changelog lookup if the original
  declaration conflicts. Keep checkout mutation and cache handling in their
  existing owners.

The first patch covers HTTPS Git lock entries. Native forge and archive
adapters, other Git transports, downstream pins and release work remain
separate. Version-7 locks, CLI status codes and mirror layout stay compatible.
Older confctl versions can read the same locks, and their guard continues to
reject changed generic Git inputs. Consumers are installations of the confctl
CLI in unattended update jobs. The package used by both guarded updates and
the final artifact checker needs the patch to accept these inputs.
For a representative existing consumer, the local read-only
`vpsfree-cz-configuration` checkout for `2026-12-11-snajpagent-portal-integration`
declares `github:vpsfreecz/confctl` in `flake.nix` and uses both entry points in
`.github/workflows/daily-update.yml`. Its lock pins the confctl base above.

## Documentation and risk

The README links to `docs/flake-inputs.md`. Its guarded update section owns the
source contract and authentication requirements for operators. The man page
points to that section for the list of supported sources and the reference
path remains the same. No deployment or migration procedure is involved.

Risk is high because the guard processes lock-supplied network URLs and
controls whether a candidate can replace a tracked lock. Review includes the
general, architecture, scope, and risk/compatibility lanes. The retained
independent reviewer is `reviewer0`, GPT-6.2 Sol at xhigh.

## Verification reported by the implementation owner

- Focused RSpec in the confctl Nix shell passed 194 examples covering
  `FlakeLock`, `ForwardGuard`, `GitCompare`, `GuardedUpdate`, `CommitMessage`,
  `GitRepoMirror`, and the CLI.
- A follow-up focused batch passed 88 examples after the final URL format
  validation change.
- Full RuboCop passed for 110 files.
- The offline guarded-update fixture uses a Nix-shaped HTTPS lock entry and
  Git's URL rewrite to a disposable local repository. It exercises real
  ancestry, reuse of the changelog mirror, a behind-only skip and preservation
  of lock bytes, index and HEAD when an exact commit is unavailable.

The change has no migrations, dependency updates, pin streams or generated
files. Code, specs and the matching documentation belong together because
they describe and verify the same newly supported source.

## Remediation

The independent review's Important finding was that Nix can exit 0 with stale
Git data after failing to refresh its cache. The fix is folded into the sole
unpublished commit at `fdf33467c9239bedf1a1b6ead1f05a4c245d5d55`. The two
reported warning forms now fail guarded generation before installation.
Manual update, existing GitHub warning handling and strict comparison retain
their established behavior. The owner reported 67 focused examples passing,
RuboCop across 110 files, and passing normal commit hooks. The lead accepted
the targeted remediation after inspecting the exact diff and evidence.

## Transport extension

The user clarified that generic Git support should span the protocols Nix
can use for Git. The transport extension starts from the published HTTPS
implementation at `fdf33467c9239bedf1a1b6ead1f05a4c245d5d55` and belongs in a
second commit on the same branch. The final head for this review is
`770dbf37ae52e6e2a0b3a76cb597642a09e1ba61`. Review the complete two-commit
series from `a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17`, with the transport
extension in `fdf3346..770dbf3`. Both commits deliver a distinct supported
increment. The HTTPS commit was already published and independently
verified when the user requested the extension.

Review the changed lock locator validation, including SSH usernames,
absolute file URLs, scheme and authority handling, and refusal of ambiguous
locators and custom helpers. Verify that every supported locator retains the
same lock identity requirement, uses the existing Git mirror, and sends
guarded changelogs to the same remote. Confirm GitHub's exact cache key and
the earlier Nix cached-ref fix remain intact. Nix's normalized lock form is
the input contract, including SSH URLs from SCP-style declarations and
absolute file URLs from local paths. There is no new cache format or migration.

The scope is the standard Git transports that can be represented safely in a
Nix Git lock. Native non-GitHub forge types and archive adapters remain
separate. The checked-in guide remains the supported source reference.

The implementation owner's Nix 2.35.6 fixture generated two
`file:/.../source%20repo` locks and passed real Git ancestry in both
directions. The forward check exited 0, the reverse check exited 3, and both
lock files retained their exact bytes. Offline Nix probes using Git URL
rewrites also confirmed the SSH lock shapes from SCP-style inputs and
confirmed that Nix retains FTP and FTPS locators. Those probes did not test
network transfers over FTP or FTPS.

The implementation owner's full focused batch in `nix develop` passed 228
examples across `FlakeLock`, `ForwardGuard`, `GitCompare`, `GuardedUpdate`,
`NixOutputGuard`, cached fallback, changelog, mirror and CLI specs. Full
RuboCop passed for 110 files. Nixfmt, RuboCop and commit message hooks passed.
`git diff --check a5f0d8aa..770dbf3` passed. No migrations, dependency updates,
pin streams or generated artifacts are present.

The retained reviewer found no Blocking or Important issues. The advisory
identified documentation limits for SSH usernames, network repository
paths, raw locked URL spelling, and SHA-1. The final unpublished transport
commit `03c69d9437c9a1774fca9a4ae7fd54a03d82d7f4` incorporates the guide
clarification. The exact `770dbf3..03c69d9` diff touches the guide alone.
Commit hooks and base-to-head whitespace checks passed.
