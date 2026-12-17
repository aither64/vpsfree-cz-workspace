# Make confctl forward-only updates work with Git-backed inputs

## Goal and scope

Use the same Git ancestry policy for `inputs update --forward-only`,
`inputs channel update --forward-only`, `inputs machine update --forward-only`
and `inputs check-update`, regardless of how Nix fetched a Git-backed input.
An unchanged HTTPS Git source on GitLab is the first acceptance case. The one
affected project is `vpsfreecz/confctl`.

The verified upstream `master` is `a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17`.
In `lib/confctl/inputs/forward_guard.rb`, `ForwardGuard#source` rejects anything
outside the supported `github.com` lock shape, before Git runs.
`lib/confctl/inputs/git_compare.rb` then constructs a GitHub clone URL, although
`lib/confctl/git_repo_mirror.rb` already compares two commits from a supplied URL.
`GuardedUpdate` and the read-only `check-update` route share the guard, so this is
one change at the lock-to-Git boundary. The generic `git` lock carries a Git URL
and exact revision even when Nix originally received a `git+https` flake reference.

<a id="first-patch"></a>

## Generic Git sources

The published first patch at `fdf3346` covers the reported HTTPS failure.
The user clarified that generic Git support must span the standard
transports supported by Nix. The next patch completes transport coverage
on the same branch and keeps GitHub's exact clone URL and warm mirror reuse.

Keep the existing `github.com` source recognition, validation and exact clone
URL. confctl already uses ordinary Git for this path. Its performance benefit
comes from the shared mirror cache. A warm mirror reuses local commits and
fetches only missing IDs. Keeping `https://github.com/OWNER/REPO` with the
existing spelling avoids creating a second mirror for GitHub inputs.

The sibling resolver for Nix `type = "git"` is selected by the locked type.
Resolve the existing GitHub path and the generic path to a clone URL, then use the same
mirror and ancestry checks for both. If a recognized source fails validation
or Git cannot fetch its history, return the existing error. Source dispatch
does not retry the same input under a different interpretation.

The first patch covered the common resolver and mirror interface, the HTTPS
GitLab regression, and its matching documentation. The current patch extends
locator validation using the standard transport forms Nix records. Confirm
that guarded changelogs reuse the same clone URL and that an inaccessible
repository still fails with an evidence error. Native forge expansion and
recognized archive routes can follow independently.

Nix may lock an explicit local fetcher attribute as `file:/absolute/path`.
Normalize it to `file:///absolute/path` for Git and the cache, sharing that
normalization with changelogs. The raw locked URL remains part of source
identity. A portable comparison needs an absolute local path.

## Supported sources

The table gives the target coverage across the first patch and follow-ups.

Resolve each changed locked node into a Git remote, immutable commit ID and
comparison identity. The comparison identity covers the locked fetcher,
repository, fetch selectors and extraction settings. Use `locked` as evidence.
`original` can describe a registry alias or moving branch and cannot supply
missing history evidence.

| Locked input | How to locate the Git history |
| --- | --- |
| `git` | Read the locked Git URL and full commit ID directly. Support HTTPS, SSH, HTTP, Git, FTP, FTPS and absolute local file URLs, subject to the installed Git's available transports. Treat Nix's `git+` as a wrapper and use Nix's normalized SSH form for SCP-style inputs. Keep the scheme, host, port, user and repository path significant for generic URLs. Cover GitLab, GitHub, self-hosted forges and ordinary Git servers with the same resolver. |
| `github`, `gitlab`, `sourcehut` | Map the locked host and owner/repository fields to the native Git clone endpoint following the matching Nix fetcher's convention. Use `github.com`, `gitlab.com` and `git.sr.ht` as the respective defaults. Preserve the existing GitHub URL spelling and lack of a `.git` suffix. Validate an explicit forge host and use the exact instance from the lock. Support subgroup paths only where the Nix fields or the direct Git URL represent them unambiguously. |
| Git-backed `tarball` | Start with exact commit archive routes with a defined Git mapping. Cover GitHub/codeload and GitLab's public commit-archive route. Require the exact repository and immutable commit in the route, and agreement with a separate locked `rev` when supplied. Match the archive format and all non-revision URL components across the two locks. Any additional archive host or route needs a concrete mapping and fixtures before it can enter the supported set. |
| Other inputs or insufficient evidence | Leave unchanged entries alone. A changed path, generic file or opaque tarball, unresolved indirect input, ambiguous relative Git locator, unsupported transport, or lock without a provable commit and repository yields exit 1. A SHA in a filename, a caller-supplied tarball `rev`, `revCount`, timestamp or NAR/tree hash alone supplies no ancestry evidence. |

Initial archive fixtures should cover
`github.com/OWNER/REPO/archive/SHA.tar.gz`,
`codeload.github.com/OWNER/REPO/tar.gz/SHA` and
`gitlab.com/NAMESPACE/PROJECT/-/archive/SHA/PROJECT-SHA.tar.gz`. Each fixture
must identify the same repository on both sides, with the full commit ID in
every revision-bearing segment. Include a negative fixture for an unrelated
archive URL that embeds a valid SHA.

This plan interprets fetch-path independence as equal policy for updates within
each supported source. Switching a dependency's fetcher, host, repository URL,
locked ref or extraction settings remains a manual source change even if the
two revisions happen to belong to the same Git repository. The archive mapping
establishes Git history for the lock's source. Nix continues to fetch the input
and verify its content hash.

## Implementation sequence

1. **Resolve locked sources and extend the guard.** Add a small resolver under
   `lib/confctl/inputs/` and use it in `forward_guard.rb`. Define and validate
   fields for each locked shape. Compare the repository and stable attributes
   before requesting history. Keep `dir`, node `flake`, the locked `ref`
   and Git options such as `submodules`, `lfs`, `exportIgnore`, `shallow`
   and `allRefs` stable. Treat signing settings, when supported, as stable
   attributes too. Use actual lock fixtures to establish defaults and types.
   At a changed revision allow only documented revision-dependent fields to vary,
   including `narHash`, `lastModified`, `revCount` and forge `treeHash` where
   emitted. At the same effective revision any change to the locked record
   still rejects, including a hash or metadata change. Malformed or unknown
   fields fail closed. Keep unchanged-node detection, graph traversal, alias
   handling, removal checks and the current requirement that new paths have a
   supported immutable Git source.

2. **Compare via the existing Git mirror.** Change `GitCompare#compare` to
   take the resolved clone URL and two full commit IDs. Keep logical-path
   diagnostics and deduplicate results by URL/revision pair within a validation.
   Reuse `GitRepoMirror` and its full per-URL mirror, locking and exact-commit
   checks. Preserve the SHA256-of-exact-URL cache key, cached GitHub reuse and
   on-demand fetches of missing IDs. Confirm that negative results still require
   complete history and that missing objects, shallow or partial mirrors, fetch
   errors and unexpected Git failures yield exit 1. Use the existing supported
   full SHA-1 format. Validate the URL and confirm unchanged identity before
   contacting the remote. Use Git's ordinary
   credential helpers and SSH configuration. Reject embedded secrets,
   executable helper syntax, option-like targets and ambiguous URLs from locks.
   Keep diagnostics free of credentials and raw Git errors. This work requires
   no provider API token for public Git history.

3. **Carry resolved revisions through guarded output.** In
   `lib/confctl/flake_lock_diff.rb` and the guarded path into
   `inputs/commit_message.rb`, use the verified revision and clone URL when
   a recognized archive supplies its SHA in the URL or a forge lock has no
   clone URL. Keep the Git remote used by guarded changelogs aligned with the
   one validated for ancestry, including mirror reuse. Preserve scope to
   accepted selected inputs, ordinary soft changelog failures, and
   `--no-changelog`. Preserve the existing unguarded and `inputs set` paths.
   Keep `inputs/nix_output_guard.rb`'s current GitHub fallback protection.
   During the real-Nix check, establish whether a failed supported fetch can
   produce a stale candidate with a success status. Handle an evidenced fallback
   at candidate generation, where it belongs. `check-update` compares supplied
   artifacts without invoking Nix.

4. **Document, verify and prepare the package.** Update
   `docs/flake-inputs.md` for maintainers of unattended updates and adjust the
   CLI reference in `man/man8/confctl.8.md` if its description needs to change.
   Document recognized sources, Git authentication, the ancestry/evidence
   distinction, status codes and cache behavior. Keep the initial GitLab
   regression independently reviewable within the feature. Before integration,
   run the focused checks, independent final review and the integration checks
   below on the resulting branch under the repository's normal workflow.

Steps 1 and 2 jointly establish the resolver/comparator contract. Step 3 depends
on their resolved URL and revision. Add regression coverage with each step.

## Acceptance and verification

| Scenario | Expected result |
| --- | --- |
| GitLab over HTTPS with the same locked ref and fresh revision-dependent metadata | Forward ancestry succeeds, exit 0. Keep an offline fixture shaped like the reported Nix 2.35.6 lock. |
| Old and new commits reversed | Strict `check-update` exits 3. A guarded update skips the entire behind-only attempt, exits 0 if all other attempts succeed, and can install independent valid progress in the same invocation. |
| Divergent commits, repository/fetcher/extraction changes, removed paths or metadata-only changes at the same revision | Exit 3 on supported inputs. A known hard rejection alongside a behind path still fails. |
| Missing commits or parents, unavailable remote, unsupported source, malformed lock or malicious/ambiguous locator | Exit 1 even alongside a behind path. No fetch for a changed endpoint or invalid locator. |
| Mixed GitHub/GitLab inputs, nested `follows` aliases, native forge locks and committed archive inputs | One ancestry policy for all reachable dependencies, aliases share evidence, and acceptance/rejection matches the corresponding ordinary Git histories. Existing GitHub cache paths and summaries still work. |
| A hard failure after a previous candidate was accepted in memory | Both supplied files remain untouched in `check-update`. Guarded updates leave the original lock bytes, index and HEAD unchanged and never call the commit step on validation failure. Final graph validation remains strict before the single atomic install. |

Use a tiny local Git graph with an ancestor, a descendant and a divergent tip.
Stub resolver/mirror boundaries only for URL mapping and injected failures.
Exercise real Git for ancestry, exact objects and warm/cold cache reuse. Use an
actual Nix-generated reference/candidate pair for generic Git, including a local
transport fixture, and check realistic native forge and tarball lock fixtures.
Check the GitLab case as a local regression with full lock fields and a real Git
graph. An online check of the public GitLab example can supplement that fixture.

Run focused RSpec in `nix develop` for
`spec/inputs/{forward_guard,git_compare,guarded_update,commit_message}_spec.rb`,
`spec/git_repo_mirror_spec.rb` and
`spec/confctl/cli/inputs_forward_only_spec.rb`, plus resolver specs. Run RuboCop
and the full RSpec suite using the repository's usual commands. After review,
run the targeted real-Nix guarded update and installed CLI checks with the
packaged Nix and Nix 2.35.6 where they differ. Reuse existing Nix fixture and CI
infrastructure. No cluster is needed for these acceptance cases.

## Compatibility, rollout and recovery

Keep the version-7 lock format, CLI flags, exit statuses and existing cache
layout. There are no schema changes or mixed-version deployment dependencies.
Keep the current minimum Nix contract for generated candidates. Older confctl
can read the locks and mirrors, but its guard still rejects newly supported
source types. After release, update the confctl package used by both the
scheduled updater and its final artifact checker. No configuration or downstream
pin changes are required to implement the feature.

If Git evidence is temporarily unavailable, keep the baseline, diagnose the
reported input/cache entry and retry from a fresh checkout after restoring
access. Existing validated candidates left after commit-hook failure retain the
current recovery behavior. Rolling back the confctl package preserves the lock
and returns the old source support.

## Carrier netboot CI failure

The user asked this session to own the failure that reproduces on upstream
`master` and the earlier HTTPS head. The generic Git merge and netboot fix
are separate. Compare the failed tests and their artifacts to identify the
first failing component, then fix and verify it in the owning project.

The user authorized local integration tests and interactive debug mode.
Start with the retained CI logs. If a VM run is needed, use a targeted
debug run and reuse its guests for the necessary probes. Avoid repeated
boots during diagnosis.

Source references for the plan

- [confctl guarded inputs at the inspected revision](https://github.com/vpsfreecz/confctl/blob/a5f0d8aa/docs/flake-inputs.md#guarded-automated-updates)
- [Nix 2.35.6 Git fetcher](https://github.com/NixOS/nix/blob/2.35.6/src/libfetchers/git.cc)
- [Nix 2.35.6 forge archive fetchers](https://github.com/NixOS/nix/blob/2.35.6/src/libfetchers/github.cc)
- [Nix 2.35.6 tarball fetcher](https://github.com/NixOS/nix/blob/2.35.6/src/libfetchers/tarball.cc)
## Consumer pin refresh

Update the two fleet configurations' root confctl input and the five
dependency-update workflow pins to confctl master at
`404450cc62dbdf13a6ab99de7e9d7f4ba15332ad`. This revision includes the
verified generic Git transport and carrier netboot fixes.

Use each maintained target branch as the base. For fleet locks, confirm
channel ownership and update the individual input with its owning tool.
Check the full lock graph diff for changes outside the confctl input. For
workflows, update the exact flake revision and its matching documentation
link. Preserve triggers, permissions, workflow logic, and action references.
Verify that Nix resolves the new revision and exposes the commands each
workflow uses. Keep product checks proportional to a dependency-only change.

The five workflow pins advance across the change that skips behind-only
candidates during guarded generation. Adopt that behavior from current
confctl master and retain strict checking of the final lock in each
workflow. The two fleet pins already have that behavior.

Publish one focused commit per affected repository on the session feature
branch. The updates have no schema or state migration and can be reverted
independently. Default-branch integration and deployment require their own
authorization.
