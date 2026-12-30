# Livepatch-only Linux policy sibling S

## Current result and boundary

Prepared locally on 2026-12-30 for the user-approved bounded alternative in
[design.md:88–116](design.md#only-proposed-alternative-one-livepatch-only-linux-sibling).
The single C-file sibling is committed and source quick checks pass. It is not a
published source, admitted livepatch, compiled candidate or runtime result.
Native `.123` remains unchanged. B/C's existing HOLD and strict rejection evidence
remain in force until their separate prerequisites, release and qualification.

The lead released this dedicated package at 12:32 UTC and confirmed the existing
command-local Git identity/sign-off convention at 12:35 UTC. No OS edits, product
build, Nix evaluation, publication, version ref, review invocation or runtime action
was performed. The source edit is only `fs/nfs/fs_context.c`, mode `100644`.

## Exact local provenance

| Item | Value |
| --- | --- |
| Repository / origin | `linux` / `git@github.com:vpsfreecz/linux.git` |
| Registered worktree | `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-30-nfs-hard-mounts-team/linux-livepatch` |
| Full local source-only ref | `refs/heads/2026-12-30-nfs-hard-mounts-team-livepatch-source` |
| Sole parent | `22b531a15b21fb6631fecb059e1684163570d626` |
| Parent tree | `ab6d8f8d2e91d25771922145bced25d0677dd03b` |
| S commit | `31c0aca1f9509866b3ff32414525787eb9bbfc71` |
| S complete tree | `8e971cfa63830683e48c76590c7f4bd99247eb41` |
| Pre-image C blob | `436ff0907a1924b9cc9c6ce4b56687767d3ce1df` |
| S C blob | `cbec2f9a430e2b57803dca5ae867a811c01d11b1` |
| Author / committer / sole sign-off | `Jakub Skokan <jakub.skokan@havefun.cz>` |
| Preserved native commit | `9247251ccab9bf29ca3811515c5e2ea2ec2fba2e` |
| Preserved native tree | `cac98d1f180265031f67606c5df9fec936f71fd5` |
| Preserved native C blob | `97657a7513bd94dafe2286db59c41cea2d04f5f2` |

No remote source-only ref was selected or pushed, and no remote equality proof is
claimed. The registered native branch still points to the exact native commit.
The dedicated S worktree and index were clean after commit and final source checks.
Registered comparison capture succeeded for the exact parent/S pair above using
`dev-session worktree capture-comparison ... linux-livepatch --as-is --base ... --head ...`.
The repository-wide commit-message/added-line task-reference check also passed
for this complete parent-to-S range.

## Source contract and complete-tree equality

The parent and exact `.120` / `.122` source commits
`51d3bf4c5324ac7d915770e82bba230dcd67959d` and
`94fd94e70368d92109f5191be0ca9c37cbf208fd` all carry the pre-image blob above.

- Replace the four forced-soft executable lines at 1408–1411 with four policy
  comment lines, retaining the existing blank line 1412. The comment explicitly
  preserves parsed hard/soft/softerr and requires native namespace-tree
  cancellation for container teardown.
- On the existing definition line 1516 add only
  ` __section(".text.nfs_get_tree")` after `static int`.
- Parent and S each have 1690 lines. No `#line`, compiler flags, helper, alternate
  policy, parser, cancellation, framework or other source change was introduced.
- Remove exactly that four-line comment **plus its following blank line**, and
  the attribute **with its leading separator**. The resulting C bytes equal the
  native blob. Rebuilding the containing Git trees with only that normalized blob
  gives the exact complete native tree `cac98d1f...`, not just equal C tokens.
  All other tracked bytes, modes and symlinks are inherited unchanged.

The explicit section attribute tests the bounded partitioning hypothesis. This
source proof does not establish emitted function closure, KLP stack coverage,
forward/reverse lifetime safety, successful compilation or ordinary removal.

## Canonical unedited format-patch

[Canonical bytes](livepatch-source-sibling.patch) were generated twice, with exact
byte equality, by the unmodified command in this registered worktree:

```sh
git format-patch -1 --stdout 31c0aca1f9509866b3ff32414525787eb9bbfc71
```

- Git: `2.56.1`; no matching effective `format.*`, `diff.*`, relevant
  `core.{abbrev,quotePath,attributesFile,eol,autocrlf}` or `i18n.*` configuration.
  No command-local format overrides or postprocessing. Git's normal signature is
  retained. B/C must record the same generation environment independently.
- Export SHA-256: `faabeed5956b0d48ccc77d0f126170d51a6efb77f104674dd69e133a41341caf`.
- Export Git blob: `22ed5f76c4c18f4da72439fd8ce4a181c7c79978`.
- Stable patch ID: `ef959cff45c4dbb18b2de58c97cbe62b6e212a34`, independently confirmed
  with `git diff-tree --root -p S | git patch-id --stable`, associating that diff
  explicitly with S. On the raw mbox, the parser's second field echoes historical
  `563bbb35e8753e1bb34dad19ebeec8962ee3c1cd` from the message; this is **not** S's
  identity. The first-field stable patch ID is equal, and the unchanged mbox's
  `From` header, exact SHA-256 and commit/tree independently bind S.
- Native `.123` export remains SHA-256
  `fbc61c0074c6b965d9e7b554e5fcdfe7198a915aeef0180b48a4ce4c68c4b15d`.

## Checks, history and documentation

[Source/check log](livepatch-source-sibling-checks.log) records the exact source
transformation, complete-tree construction, commit, export and checks.

- Passed `git diff --check` and strict `scripts/checkpatch.pl` for the source diff
  and the final complete exported patch, including its sign-off.
- Passed GNU patch `2.8.1` forward and reverse application with `--fuzz=0` on each
  of the three exact **unprefixed** C source blobs. Output was exactly the normal
  one-line patching message: no offset or fuzz. Checked exact resulting S bytes
  and restored pre-image bytes. `git apply --check --verbose --whitespace=error-all`
  also passed. Only disposable single-file scratch was used, then removed.
- The first one-off precommit check incorrectly assumed a total of 1713 lines and
  stopped. Source was correct and unchanged; the corrected check compared the
  measured parent/S counts, 1690/1690, and exact definition position. This was not
  a product failure; both attempts remain in the log/history.
- Normal commit used `git -c user.name=... -c user.email=... commit -s -F ...`.
  No Git configuration was changed and no hooks were bypassed. Linux declares no
  hook framework and its default hooks directory contains samples only; no active
  hook execution is claimed. Source checkpatch ran separately.
- Local maintained-lineage inspection found the unversioned native policy owner
  as v1 and no higher existing retry-policy revision. The opposite forced-soft
  policy v2 and namespace-cancellation v3 are separate owners. S is one v2 owner,
  not a fixup on native `.123`. Its chronological history explains v1 and v2;
  Pavel Snajdr's original policy contribution and exact cancellation-port source
  are credited without inventing another human sign-off or upstream/CVE claim.
- Complete parent-to-head history is exactly one logical policy commit. No
  migration, persisted-format change, obsolete approach, extra pin or repair
  commit is included. No existing native or release history was rewritten.
- Durable rationale belongs in the nearby C comment and full commit message.
  Temporary candidate status, provenance and test limits belong here; no broad
  product-documentation change was necessary. Lead owns shared state updates.
- Native IRC supplied the verified same-session roster. The optional CLI roster
  read returned HTTP 409; this did not trigger a retry or transport substitution.

## Next dependency — lead and B/C owners

Lead owns acceptance, shared tracking, independent review invocation and any later
source publication decision. Before published consumption, separately choose and
verify the exact source-only remote ref/commit; never use a native version/default
or series ref or label S as native delivery.

B/C owners must independently regenerate these exact bytes, compare both numbered
payloads and each mode's actual materialized input, and verify zero-fuzz/zero-offset
application **after their exact ordered prefixes** as well as native source. No
prefixed or mode-materialized input was checked by this package. The real producer
must still apply this batch to native source before the unchanged framework.
Four target/mode emitted proofs, actual predecessors, strict unchanged inspector,
fresh input/module/closure identities, review and qualification remain required.
No product build/evaluation or mutation is released by this handoff.
