# Packages B/B2/B3: security livepatch backport and coverage guide

Package B2's durable addressed-issue coverage extension was accepted. The B3
source-breadth suitability clarification is committed and published for the
planned full batch/code review. It is not merged, deployed or authorized for
rollout.

- Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-18-livepatch-backport-process/>
- Repository: `git@github.com:vpsfreecz/vpsadminos.git`
- Target branch: `staging`
- Feature branch: `2026-11-18-livepatch-backport-process`
- Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-18-livepatch-backport-process/vpsadminos`
- Base: `52eb4de029f385c3e2d1b614d9b6ff32bbfb29bf`
- Reviewed old head: `12ed120956007c627c4e9596c553ea87814e0fde`
- Prior accepted head: `3a5286a73ea16a362b9d66b20a69468d60a3bce6`
- B2 extended head: `0764699690586d4b49b53e2988fba408e3a00684`
- B3 extended head: `805b72da52ddd8e01e4ef38af449c472d72deccf`
- Remote feature head: `805b72da52ddd8e01e4ef38af449c472d72deccf`

## Scope and history

The complete `origin/staging..HEAD` series contains one commit:

```text
805b72da52ddd8e01e4ef38af449c472d72deccf docs: add security livepatch backport workflow
```

Diffstat and file inventory:

```text
 docs/os/livepatches/process.md            |  19 +
 docs/os/livepatches/security-backports.md | 260 ++++++++++++++++++++++++++++++
 docs/os/livepatches/template.md           |  37 +
 skills/manage-livepatch/SKILL.md          |   7 +
 4 files changed, 323 insertions(+)
```

- `docs/os/livepatches/security-backports.md`: new parameterized selection,
  approval, residual-risk and generic-process handoff guide.
- `docs/os/livepatches/process.md`: stable-range discovery pointer plus the
  small generic coverage/readiness agreement check; exact selected fixes retain
  the direct path.
- `skills/manage-livepatch/SKILL.md`: matching routing distinction; stable
  maintainer commands and qualification interfaces are unchanged.
- `docs/os/livepatches/template.md`: compact target-level issue/CVE coverage
  index and readiness review checks.

There are no schemas, APIs, payloads, livepatch descriptors, kernel sources,
runtime behavior or CI workflow changes. There are no migrations. The branch
has no repeated update stream, superseded implementation, obsolete version or
transitional migration to consolidate. The single commit is the final logical
history.

## Historical Package B review remediation and head migration

Reviewer0 requested two Important documentation fixes and no Blocking or
Advisory changes. The old head was amended in place, preserving the one-commit
logical history and commit message. The old-to-new delta is confined to
`docs/os/livepatches/security-backports.md`:

```text
 docs/os/livepatches/security-backports.md | 33 ++++++++++++++++++-------------
 1 file changed, 19 insertions(+), 14 deletions(-)
```

The old and new ranges are not patch-equivalent because the new head contains
the requested substantive clarification. `git range-diff` maps the old single
commit directly to the new single commit and shows only these fixes:

- bibliographic citation/link corrections are exempt only when the identical
  selected source object and content remain selected; a corrective commit,
  selected source object or selected payload change renews approval;
- ordinary adaptation of the approved source remains under the existing
  generic process rather than gaining a per-edit selection gate;
- the packet now records the exact five-value `Livepatch suitability` result
  separately from `Selection disposition`; and
- the residual-response table now preserves separate suitability and action
  columns, including explicit `unsafe_or_unsupported` versus `unassessed`
  outcomes.

The base did not change. No migration, schema, repeated-update or compatibility
lineage changed. The old feature head and its CI run are superseded; only the
new exact head is current.

## B2 coverage extension and head migration

The user added durable vpsAdminOS documentation of issues and CVEs addressed by
future backport batches. The accepted A3 design extends the existing target page
and template rather than adding a registry, schema or advisory dependency. The
prior accepted head was amended in place so the complete feature remains one
logical workflow commit.

The `3a5286a73..076469969` delta is:

```text
 docs/os/livepatches/process.md            | 13 +++++++++++
 docs/os/livepatches/security-backports.md | 38 ++++++++++++++++++++++++++++++
 docs/os/livepatches/template.md           | 37 ++++++++++++++++++++++++++++++
 3 files changed, 88 insertions(+)
```

`git range-diff` maps the prior one-commit range to the new one-commit range,
including the updated commit message and this exact documentation extension.
The ranges are deliberately not patch-equivalent: B2 adds new authorized
coverage behavior and therefore requires a fresh independent General review.
No prior selection, payload, runtime or target-page coverage claim changed.

The extension requires every future approved batch, whether range-selected or
directly supplied, to update the existing per-kernel target page before
readiness. The index records issue/CVE or non-CVE identity, concise correction
and scope, first complete effective correcting livepatch, fix IDs and immutable
source provenance, and recorded qualification/operator status. It preserves
the first complete correction across additive successors and does not assign an
ineffective earlier attempt the fixing ordinal.

Readiness compares the index and release section with descriptor and ordered
payload ownership using the same immutable fix/source/payload mapping. An
explicit verified later CVE association may enrich a published page while the
original producer CVE metadata remains unchanged. Unpublished candidates keep
the existing identity and rebuild rules. Planned, skipped and unqualified work
cannot be presented as delivered, and per-node activation still requires
separate runtime evidence.

The B2 change does not edit `skills/manage-livepatch/SKILL.md` or the current
`docs/os/livepatches/6.12.113.md` page. Actual coverage rows belong to a future
approved D2 batch. Candidate packet `LP-6.12.113-114-118-r1` is unchanged.

## B3 source-breadth clarification and head migration

The bounded B3 correction amends the accepted B2 head in place. The
`076469969..805b72da5` delta is confined to the generic suitability section:

```text
 docs/os/livepatches/security-backports.md | 9 +++++++++
 1 file changed, 9 insertions(+)
```

Function count and hot-path reach now trigger closer assessment rather than
serving as evidence that a fix is unsafe to livepatch. For an important
applicable fix, the guide requires tracing the exact target's active-object and
old/new transition invariants before recommending a native-only response. An
incomplete assessment remains `conditional` or `unassessed` with named missing
evidence. `unsafe_or_unsupported` requires an identified compatibility,
transition or artifact limitation. Artifact qualification remains independent
of source assessment.

The correction does not make publicity sufficient for relevance or safety and
does not force an unsafe fix into a livepatch. It changes no selection approval,
payload, descriptor, target-page coverage row, qualification behavior or source
pin. It is intentionally not patch-equivalent to B2. `git range-diff` maps the
old one-commit range to the new one-commit range with only this nine-line
addition; the base and one-commit logical history remain unchanged. The source
selection approval receipt remains lead-owned, and r1 source records remain
source-owner1-owned.

## Documentation routing and fidelity

| Topic | Reader / class | Authority and route | Fidelity evidence |
| --- | --- | --- | --- |
| Stable-range security fix discovery | vpsAdminOS maintainer / maintained procedure | `docs/os/livepatches/security-backports.md` | Pins exact target, source endpoints, CNA snapshot, policy revision and completeness scope |
| CVE, fix and prerequisite selection | vpsAdminOS maintainer / source review | New guide, with the security-advisories CVE-selection policy referenced at its current branch | Records exact ordered corrective commits, transitive prerequisites, corrections and many-to-many issue/fix mapping |
| Selection approval | User and maintainer / phase boundary | New guide | Requires exact proposal revision and named fix groups before payload authoring; changed source objects/content renew approval while bibliographic corrections do not |
| Suitability and selection action | User and maintainer / decision record | New guide and session selection packet | Records the exact five-value suitability result separately from include, conditional, defer, native-update or exclude action; source breadth prompts invariant review rather than proving unsafety |
| Important skips and residual risk | User and maintainer / decision record | New guide and session selection packet | Keeps unsafe/unsupported and unresolved skips distinct, with owner and next decision |
| Addressed issue/CVE lookup | Kernel, livepatch and advisory maintainers / durable target reference | `docs/os/livepatches/<kernel-version>.md`, defined by `template.md` | Summarizes source coverage and recorded qualification/operator status while release sections and descriptors remain authoritative |
| First correcting release and provenance | Kernel/livepatch maintainers / durable target reference | Coverage row linked to the authoritative release section | Uses the first complete effective correction, fix IDs, canonical repository/full commits and first stable release or truthful provenance |
| Later CVE association | Kernel/livepatch and advisory maintainers / durable association | Target coverage row plus immutable published fix/source/payload mapping | Allows explicit verified later association without rewriting producer metadata or implying new qualification/deployment |
| Batch authoring and qualification | vpsAdminOS maintainer / existing generic process | `docs/os/livepatches/process.md` and existing target-page template | Approved groups hand off exact provenance and applicability; generic mechanics remain unchanged and the template extension adds coverage documentation only |
| Exact manually supplied fix | vpsAdminOS maintainer / direct route | Existing process and `manage-livepatch` router | Explicitly bypasses the range-selection preparation while retaining ordinary provenance and safety checks |
| Optional advisory consumer | Advisory maintainer / independent workflow | Linked security-advisories policy and that repository's existing workflow | No dossier, vpsAdmin read, API access or reporting gate is a livepatch prerequisite |

The guide is standalone for livepatch selection: it does not require a
security-advisories checkout, dossier, vpsAdmin API access or private production
evidence. It references shared source, relevance, exposure and uncertainty
principles without importing prior-report, dossier, draft or publication gates.

## Checks

The B2 technical draft passed a full main-agent writing/fidelity pass before
commit. B3 used the lead's prewritten, writing-reviewed paragraph without
editorial expansion. Final whitespace, link-delta, strict rendering and hook
checks ran on the published B3 content.

| Command or inspection | Result |
| --- | --- |
| `git fetch origin staging` and ancestry comparison | Passed; `origin/staging` remained at the exact base before commit |
| `nix build --dry-run .#devShells.x86_64-linux.default` | Passed; dependency graph contained no Linux kernel, kpatch or livepatch producer build |
| `nix develop .#vpsadminos --command mkdocs build --strict` | B2 draft and final checks passed with exit 0; final MkDocs render was 1.02 seconds after shell setup |
| `git diff --check` / `git diff --cached --check` | Passed for the final B2 and B3 ranges and staged amended content |
| Focused B2 field/link/agreement assertions | Passed for coverage columns, immutable mapping, later-CVE association, first effective correction and separate activation evidence |
| Protected-path comparison | Passed; `manage-livepatch` and current `6.12.113.md` have no B2 delta |
| Internal changed-page link targets | Passed; process, guide, policy, template and routed source paths exist |
| Authenticated GitHub content lookup for the external CVE-selection policy | Passed for `docs/cve-selection.md` on `2026-07-13-security-advisory-automation` |
| `skills/manage-livepatch/quick_validate.py` | Not present; no repository skill validator was available |
| `nix develop .#vpsadminos --command overcommit --run` | Passed: Nixfmt and RuboCop |
| Commit pre-commit and commit-message hooks | Passed on the B2 amended commit: Nixfmt, single-line subject, text width and trailing-period checks |
| `git range-diff` and prior-to-B2 diff | Mapped one prior commit to one new commit; B2 adds 88 lines across exactly three documentation files |
| B3 paragraph and link-delta inspection | Passed; exact nine-line generic paragraph, no CVE-specific wording and no new or changed Markdown link |
| B3 strict render | `nix develop .#vpsadminos --command mkdocs build --strict` passed with exit 0; MkDocs rendered in 1.04 seconds |
| B3 hook suite | `nix develop .#vpsadminos --command overcommit --run` passed RuboCop and Nixfmt; amended commit passed Nixfmt plus all commit-message hooks |
| B3 history comparison | `git range-diff` mapped one B2 commit to one B3 commit with the exact nine-line addition; no migrations or repeated update stream |
| Remote publication proof | Fresh `git ls-remote` returned `805b72da52ddd8e01e4ef38af449c472d72deccf` for the feature ref |

The generated documentation site is a disposable ignored artifact at
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-18-livepatch-backport-process/vpsadminos/site/`.

The initial implementation's fresh verification watcher stopped before
launching because its identity preflight did not resolve a session from its
launch context. It ran no build and left no uncertain effects, so the parent
fallback ran the strict command. During remediation, the first strict command
generated a fresh site but its process handle was lost before the exit status
could be captured. After reconciling that the process had ended, the now-realized
exact command was repeated once and returned exit 0 in 10.5 seconds.

For B3, the first combined strict-render and hook command realized a refreshed
Nix shell and outlived the original tool handle. Parent monitoring confirmed
that its process tree ended before any retry. The exact strict-render and hook
commands were then repeated once in the realized shell, returning exit 0 in
15.0 seconds total. The first commit and push attempts outside that environment
were safely refused by Overcommit's signature check without creating a commit
or updating the remote. Signing and running the same operations inside
`.#vpsadminos` preserved all required hooks; the exact-old-head lease then
published the amended commit.

No livepatch qualification check, kernel build, VM campaign, deployment or
rollout was run or justified for this documentation-only package. The workflow
path filters exclude these paths from livepatch qualification. The lead owns CI
observation and final full batch/code review. Package B3 remains owned by
`implementer0` for any review fixes. The lead also owns the corresponding
`state.md` phase update; this evidence file intentionally does not edit the
lead-owned plan, state or design.

## Vulnerability-selection scope correction

The later selection-policy correction starts from clean application head
`d74e4bd56a13cb18df2c0e1a3d2e995f622e6287`, tree
`45e6e177bf828070eb221fe1b8054da63813be13`, on base
`30565844b628eda7af39e1f540dee9f05558146c`. The dated backup
`2026-11-21-selection-guide-before-rewrite` preserves that exact head. The
isolated topic and canonical feature branch now end at
`c15a03f1c0cc0af8970d5c6547f051b80f508d3f`, tree
`a8a46b066a6f8057705c7c39c603ab3ba480c532`.

The final source delta is exactly one maintained guide:

```text
 docs/os/livepatches/security-backports.md | 49 ++++++++++++++++++++++++++++---
 1 file changed, 45 insertions(+), 4 deletions(-)
```

The guide remains vulnerability-only. It explicitly keeps source-proven
security fixes without assigned CVEs, later corrections and exact prerequisites
in the source inventory while assigning non-security changes an outside-scope
disposition. An ordinary correctness fix can enter this range-selected group
only as a necessary prerequisite of a selected vulnerability. The generic
direct route for a separately requested exact fix is unchanged.

Supported explicit host and container configuration is part of target
applicability. In particular, KVM exposed to vpsAdminOS containers through
`/dev/kvm` cannot be excluded merely because its module does not load by
default. Automatic-load policy, unobserved workload, administrative privilege,
optional device delegation, container-confined impact and the absence of a
demonstrated container escape are prerequisites or prioritization evidence,
not standalone exclusions. A negative conclusion requires positive target
source, configuration or architecture evidence. Missing evidence remains
unresolved. A relevant vulnerability that is unsafe to livepatch remains in
the result with its native-kernel update and reboot response, residual risk and
supported interim response.

The permanent guide intentionally does not hard-code this selection run's
AMD/Intel x86_64 boundary; its existing exact-target architecture rule applies.
The current semantic selection audit, source groups and any resulting approval
remain separate work. This correction authorizes no payload, producer, target
page, module, qualification, publication, integration or rollout action.

The corrected guide SHA-256 is
`17ba0ddc180a410131e7bbc0826eea3f89ae042e6f8c9f80690628b92a8fbf7d`.
Both routers remain byte-identical to the starting head:

- `docs/os/livepatches/process.md`:
  `546d7d426c0b2e263005f4f643a86ad6124ff674f6d92a08cd9e72658fa361f6`;
- `skills/manage-livepatch/SKILL.md`:
  `33d58024dd0c66daadaeb23935eef19b3b77487d69c41608f5d2a7794cf13f8b`.

The correction is folded into the existing guide owner,
`6dd897c18ec0699c3e09e1acbb8dcd5c6742c3a0` (`docs: add security
livepatch backport workflow`). `git range-diff` marks that first owner changed
and all remaining eleven logical commits equal. The series still contains 12
commits, with `docs: record livepatch artifact inspection` last. There is no
fixup/WIP residue, migration, schema, generated dependency, native pin or
repeated update stream. The exact target-page, payload, descriptor, oracle,
qualification, producer and runtime source blobs are unchanged.

Focused link, security-scope, direct-route, exclusion, native-response,
container-terminology and one-path assertions passed. `git diff --check` passed
for the candidate and complete final range. Direct MkDocs 1.6.1 completed
`mkdocs build --strict` in 1.11 seconds; the log SHA-256 is
`1fbb0765c46483f82a1ed5d2cafb889b852cfe2e4ad3bf373c527d3c080e9d7e`.
Its only additional output is the existing informational list of three pages
outside navigation.

The one-file fixup and commit-message hooks passed using declared Ruby 3.4.12,
Overcommit 0.76.0, Git 2.54.0 and Nixfmt 1.5.0. The direct environment retains
Ruby's default-gem path beside the repository bundle so Bundler can load
`rexml` and `mutex_m`; the earlier incomplete path failed before a hook ran.
One autosquash attempt and one guarded-transfer attempt outside that exact
environment were refused by signature checks before their intended mutations.
Their states were reconciled, then the declared environment completed the
autosquash and exact-old guarded transfer. Both application worktrees and the
index are clean, no remote ref moved, and no command remains active.
