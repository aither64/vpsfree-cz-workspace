# Build and test data retention: design and verification brief

Status: settled, ready for lead acceptance and release to implementer0.
Owner: architect0. No unresolved technical decisions block this package.

## Scope and evidence

Update workspace instructions so regular `nix-collect-garbage` on aitherdev
cannot discard outputs a session still needs, while sessions promptly release
unneeded temporary build data, test images and GC roots. This is documentation
only: no runtime or host configuration changes, automation, existing-data sweep,
build, deployment, session lifecycle action or peer mutation.

Existing guidance has an authoritative storage operations page, a disposable-test
data section in verification, a top-level storage pointer and a separate
deployment route. Extend those homes; do not create another guide or copy host
collector implementation policy. Existing archive and collector rules remain.
There is no root README; AGENTS.md is the relevant instruction entry point.

Identity was verified by `dev-session current` from this session's work directory:
`2026-12-07-build-data-retention`. Both environment markers were absent and the
trusted thread binding matched. The live roster confirms architect0/design and
implementer0/implementation with workspace-write access; retained settings stay
unchanged. The initial tracking commit is
`6d31a5b736e5e23742e2fc5269c5f9a641724277` (lead supplied).

Command semantics were checked through installed Nix 2.34.9 help for `nix build`,
`nix-store --realise` and `nix-store --query`: output links may have multiple
suffixes; `--add-root` registers an indirect root; moving that link breaks its
registration; `--query --roots` reports direct and indirect roots. No root was
created and no GC was run. This is command-reference evidence, not a live GC test.

## Canonical files and interfaces

One implementation package, **R1**, owned by implementer0 in the lead-registered
`worktrees/2026-12-07-build-data-retention/workspace` feature worktree:

| File | Deliverable |
| --- | --- |
| `docs/operations/workspace-storage-retention.md` | Add the canonical `## Active build and test data` section, before explicit maintenance, covering the contracts below. Retain all existing archive/maintenance semantics. |
| `AGENTS.md` | Extend the existing Storage retention paragraph with a concise duty to protect needed outputs and promptly release unneeded owned data, linked to the new section. |
| `docs/agent-instructions/verification.md` | Route build/test preparation and disposable-data cleanup to the canonical section. Keep the existing `## Disposable test data` anchor and host-policy facts/link. |
| `docs/agent-instructions/deployment.md` | Add a short pointer requiring needed prepared outputs and rollback outputs to remain rooted through their actual consumers/recovery obligations. Leave deployment and ownership rules intact. |

The linked section is the only detailed instruction contract. Inventory belongs
in the existing session state or a linked Markdown record, not a new schema,
manifest, tool or mandatory artifact family. No sessions.md, skills, runtime,
configuration, tests or unrelated documentation changes are required.

## Required behavior and invariants

1. **Protect needed outputs before relying on them later.** Build with Nix's
   registered output-link mechanism, using a unique absolute session/attempt
   prefix, for example `nix build ... --out-link "$root_prefix"` (or the owning
   repository's `nix-build --out-link` equivalent). Enumerate every produced
   link/output; a multi-output build may append suffixes. Prefer rooting as part
   of the build to avoid an unprotected gap. A build using `--no-link` needs an
   explicit protection plan before later use; printed store paths, Git pins,
   Markdown references, `.drv` files and arbitrary symlinks are not sufficient
   proof that required output closures are protected.
2. **Existing outputs need registered roots and proof.** For an existing exact
   output, the installed Nix supports
   `nix-store --realise --add-root "$root_path" "$output_path"`. Use the real
   output path, not a derivation, a unique absent root path and the correct store.
   This is a mutating command and can substitute missing paths; do not present it
   as a read-only check. Check the command's success, resolve each root to the
   expected existing store output, and use
   `nix-store --query --roots "$output_path"` to verify its registered protection.
   A mere existing symlink is insufficient. Verify roots on the machine/store
   where protection is needed; local roots do not protect a remote store.
3. **Keep root locations stable.** Use session- and attempt-specific paths in a
   stable owned directory outside the Nix store, for example beneath the shared
   `work/<slug>/gcroots/<attempt>/`. Keep root links and raw data untracked and
   ignored. Do not reuse a shared default `result`, overwrite a root for an older
   still-needed attempt, or move a registered link without first creating and
   verifying its replacement. Do not rely on a temporary directory that can be
   cleared independently while its output is needed.
4. **Account for retained data.** Record the owning session, exact machine/store
   and paths (root and output separately), purpose/current consumer, retention
   reason and concrete release condition in existing records. Inventory sizeable
   build directories, unpacked trees, VM/test images and temporary roots, including
   failed, cancelled, superseded or abandoned attempts. Paths should identify the
   owner/attempt; a date or name alone does not prove ownership or safe deletion.
   Sensitivity and secret-handling rules still apply.
5. **Clean at safe task boundaries.** Reassess after a build/test attempt ends,
   after a retry supersedes it, after required copying/deployment/verification,
   and before handoff or a work pause. Release data and roots promptly when their
   recorded purpose is fulfilled; do not defer routine cleanup to session archive
   or the host's fallback retention. Preserve compact results, exact revisions,
   commands and necessary failure/recovery evidence first. Retain only data still
   needed for a named diagnostic, active consumer, retry, rollback or unfinished
   recovery, with its remaining condition recorded.
6. **Prove safe ownership before removal.** Confirm exact owned paths and that
   commands, runners, guests and mounts no longer use them. Where ordinary native
   teardown is authorized, use it and confirm completion; a failed check or an
   uncertain command outcome is not proof of quiescence. Leave uncertain/shared
   resources intact and record the blocker. Remove only the obsolete owned root
   links and disposable paths; never delete `/nix/store` paths directly, sweep
   shared `/tmp` or global roots, touch peer resources or invoke lifecycle/private
   cleanup helpers. Nix GC can reclaim newly unrooted store data later. Normal
   artifact cleanup does not authorize stopping, archiving or deleting a session,
   registered services, or resources governed by another recovery contract.

## Dependencies, acceptance and evidence

R1 depends only on lead acceptance of this brief and assignment of its isolated
worktree/commit window. Implementer0 owns all four feature files, necessary
instruction edits, quick checks, commits, evidence and review fixes. Architect0
owns this design only; lead owns plan/state, allocation and independent-review
invocation. Routine clarification can go directly between implementer0 and
architect0; scope changes and ownership conflicts go through the lead. No second
implementation package or parallel work is justified.

Acceptance: a reader arriving via AGENTS, verification or deployment can find
the same complete root/cleanup procedure; all six invariants above are covered;
existing archive, host retention, ownership, approval and recovery constraints
remain intact. Guidance must explicitly cover failed/abandoned attempts and
retained resources, with no promise that an arbitrary path or date proves safety.

Quick checks, bounded to this documentation change:

- Inspect the complete four-file diff and run `git diff --check` (and the final
  base-to-head equivalent after committing). Verify no unrelated changed files.
- Check new relative links and anchors from their actual source locations, and
  preserve the existing Disposable test data anchor and host-policy link.
- Compare command examples with installed Nix help; if executable shell examples
  are added, syntax-check them without executing creation or cleanup commands.
- Inspect repository-required hooks/checks before commit. No Nix software build,
  test image, runtime suite, GC run or live cleanup is warranted for this scope.

Supply exact base/head, changed-file inventory, commands/results, remaining gaps,
and the complete branch history for mandatory independent final review after
commits and quick checks. Consolidate obsolete draft/fix history into the logical
instruction change where required. Explicit migration conclusion: no migrations,
schema or persisted-state changes; no pin streams or deployed intermediate heads.
No longer integration tests are needed for this instruction-only contract.

## Compatibility, deployment and recovery

No API, protocol, schema, package, Nix input or mixed-version behavior changes.
No application deployment or machine claim is required. Existing data acquires
no automatic deletion eligibility: its owner must assess it under these rules.
Protect all still-required rollback/operation dependencies; when a root is
missing or a store path has disappeared, recover/substitute/rebuild from recorded
inputs through the ordinary workflow and reverify before relying on it.

Feature integration into workspace master remains separately approval-bound.
Until approved, publish the reviewed feature branch and keep this session active.
A documentation correction/revert follows the normal Git workflow; it cannot
recover data previously deleted by an operator. This package performs no such
deletion and does not change any original recovery contract.
