# P+G implementation evidence

Current M checkpoint: approved merge preparation is complete outside claims.
Final local feature is `81a76e5b3c39d02a03a1c32b72e84f9d842c5202` on exact
already-local staging target `9e45da2f118d5a41dac891c6d70abb47ba6c4eef`;
published feature now matches final `81a76e5b3c39d02a03a1c32b72e84f9d842c5202`
after the lead-authorized exact-lease update. Both feature and detached target
were clean at preparation; reviewer0's bounded refresh confirmation is accepted.
The lead's ff merge advanced detached target to final81a but its post-merge hook
refused trust; no default push occurred, and the lead released its claim. The
reopened bounded hook diagnosis successfully exercised actual Git-dispatched
hooks after normal signing. Lead-owned same-cell context confirmation and
integration remain; implementer1 has no active command or further configuration
writes pending. No claim, merge or default push was performed by implementer1.
Prior receipts retain their historical
exact ranges. See [M receipt](#m-merge-preparation).

Final corrected scope preserves unconditional upload of successful partial
output after a failed build. The user's clarification superseded the earlier
site-gating design. Architect0 corrected the brief and the lead accepted it
before the correction. The sole unpublished site commit was dropped; only the
OS wrapper/option changes remain. F publication preparation was cancelled.

Owner: `implementer1`, verified session
`2026-12-04-image-builder-startup-failure`. Sole file/index/commit ownership for
the two own worktrees was assigned by the lead. The lead accepted architect0's
[P+G brief](design.md) and supplied the exact option/diagnostic writing pass.

## Current checkpoint

The OS correction was committed with normal hooks and refreshed onto exact
already-local staging targets, with each equivalent range preserved below.
Both own worktrees are clean. The OS blobs are unchanged from the accepted
package and its previous checks.
Four affected actual-literal upload cases passed against the restored original
site hook; unchanged lock/generic/empty-hook checks were reused. Reviewer0 then
completed all four lanes on the refreshed final OS range with no source findings;
the lead accepted its explicit history, migration, documentation and validation
limit conclusions. The earlier review was parked before source inspection.
F2 published only the exact reviewed OS feature head, as recorded below. Later
M approval covers staging integration by the lead; no default-branch integration
has been performed by implementer1.

| Repository / own worktree | Exact base | Current head | Disposition |
| --- | --- | --- | --- |
| `worktrees/2026-12-04-image-builder-startup-failure/vpsadminos` | `9e45da2f118d5a41dac891c6d70abb47ba6c4eef` (M prepared base) | `81a76e5b3c39d02a03a1c32b72e84f9d842c5202` | Clean; one equivalent intended commit; published feature matches |
| `worktrees/2026-12-04-image-builder-startup-failure/vpsfree-cz-configuration` | `9d2ceab013e1e993dec13215df454cf7ae87e587` | `9d2ceab013e1e993dec13215df454cf7ae87e587` | Clean; exact original base; empty final series/diff |

Both feature refs `refs/heads/2026-12-04-image-builder-startup-failure`, own
worktrees and both portal registrations remain present. Worktrees were reused,
never recreated. The only history changes were the explicitly directed own-site
commit drop and local OS rebases described below. No fetch or source
acquisition ran. Portal initial-base records remain the true
original branch starts and were not rewritten to the refreshed review base.

## Changed files and tested content

| Repository / path | Purpose | Git blob of tested working-tree content |
| --- | --- | --- |
| vpsadminos: `os/modules/services/misc/build-vpsadminos-container-image-repository/shared.nix` | Stable inherited fd 9 flock before shared preparation; build/post-run exit precedence | `c39482a67b5bf4c2883495567133ad4b086a482e` |
| vpsadminos: `os/modules/services/misc/build-vpsadminos-container-image-repository/options.nix` | Preserve always-run hook contract; document `buildRc` and returned status | `ec31f9d03525739cd32b44c02dcffa8c56f35f65` |
| configuration: `cluster/cz.vpsfree/machines/build/config.nix` (unchanged) | Original unconditional rsync; no final configuration change | `37a9c5a3b76498d8342661ee7ed2912902312a74` |

Final scope is two OS files, 19 insertions and three deletions. The site hook,
rsync arguments, SSH selection and destination equal the original base exactly.
The systemd postStop command is unchanged. No osvm framework, new option, input
pin, generated file, dependency, persistent format, schema or migration was added.

## Local checks already performed

The disposable [literal harness](P-G-wrapper-check.py) extracts the actual wrapper
and actual site hook from their Nix sources, checks the exact interpolation set,
and rejects unresolved markers. It substitutes only explicit paths/name/hook
values into local command stubs. The stubs stand in for all wrapper external
commands; flock/mkdir stubs invoke the installed primitives only on temporary
paths. Neither osvm nor rsync/ssh runs. Temporary state is removed by the harness
after its owned processes exit. No daemon or production path is used.

Current harness SHA-256:
`f10659dbc89c511ab3d2043420deac6bb922446fbbe2e7fb8294be6fa3ed0c5e`.

Initial command: `python3 P-G-wrapper-check.py` from this tracking directory,
using harness SHA-256
`1ff62e70b48771f6ad065f42cb27d54f7b51322ed899d583e41c5f511b7e2df8`.
It passed ten then-intended cases in approximately 4.5 seconds, before the user
corrected the site requirement. Its OS source blobs equal the final commit
exactly. Reuse applies to the unchanged guard, generic-hook and empty-hook
behavior; its former gating conclusion is withdrawn.

Correction command: `python3 P-G-wrapper-check.py --upload-correction`. Only
the four affected site-upload cases ran, at OS head
`fccde6956371005d1c5b47bd0ba6341f64b37754` and restored configuration head
`9d2ceab013e1e993dec13215df454cf7ae87e587`, using the actual original hook
literal. All passed. Results: [P-G-upload-correction.json](P-G-upload-correction.json).
No unrelated guard checks or OS hooks were rerun, and no new OS commit was needed.

| Case | Expected and observed result |
| --- | --- |
| build 0 / site rsync 0 | Status 0; exactly one rsync (corrected run) |
| build 0 / site rsync 23 | Status 23; exactly one rsync (corrected run) |
| build 17 / site rsync 0 | Status 17; exactly one rsync (corrected run) |
| build 17 / site rsync 23 | Status 17; exactly one rsync (corrected run) |
| build 17 / generic hook 29 | Status 17; generic hook still ran |
| build 0 / empty hook | Status 0 |
| Held same-repository lock, then release | Contender rejected nonzero with accepted diagnostic; only state mkdir and flock stub called; no cache/log/repository mkdir, osvm, hook or cleanup; sentinel socket/log/disk contents and inodes unchanged; release allowed success with same lock inode |
| State mkdir failure | Status 31; no downstream preparation, VM, hook or cleanup |
| Lock open failure | Status 1; no downstream preparation, VM, hook or cleanup |
| Lock acquisition error | Status 1; no downstream preparation, VM, hook or cleanup |
| Wrapper paused in site post-run hook | Same-repository contender rejected; different repository completed; orderly hook release completed owner successfully |

Every relevant stub asserts inherited fd 9 matches the stable lock inode and
that a separate open cannot acquire it, including simulated osvm ensure cleanup
and the post-run hook. Each completed ordinary invocation leaves the lock file
present and unlockable. Argument forwarding is checked with a spaced argument,
an empty argument, a literal glob and shell punctuation. The rsync argv is
compared exactly with the existing arguments/destination.

Quick checks passed before the user correction and remain applicable to the
unchanged OS source; corrected wrappers also passed `bash -n` in the focused run:

- `bash -n` on every generated shell wrapper in the harness.
- Installed `nixfmt` 1.5.0 `--check` on the two OS files and site config file.
- `nix-instantiate --parse` on those three files; parsing only, no evaluation.
- `git diff --check` in both own worktrees.

## Hooks and current commit boundary

Existing Overcommit hooks remained active. Existing installed user/shared gems
and the installed formatter were used without Nix shell evaluation, package
realization, download or gem installation. Configuration-file signatures and
the site's custom pre-commit signature were handled through normal Overcommit
signing after inspection. The OS custom pre-commit signature was then signed
after the lead relayed the user's evaluation approval.

The superseded configuration commit had passed normal Nixfmt and commit-msg
hooks. It is not part of the final deliverable. Restoring the original branch
through normal rebase/drop retained hooks and created no replacement commit.

The first OS commit attempt stopped on unsigned custom hook signatures before
any checks ran. Inspection established that required `KernelEntryCorrectness`
runs `tools/kernel-entry-check.py`, which unconditionally evaluates base/index
catalog snapshots with `nix eval --offline`, restricted evaluation, empty
allowed URIs and import-from-derivation disabled. This exceeded the original
no-evaluation scope, so execution paused. The lead then relayed the user's exact
answer, **"Allow this offline hook evaluation"**, explicitly covering only that
mandatory hook evaluation with fetching/IFD disabled and no build/VM. No other
evaluation or operation was authorized.

After signing the inspected custom hooks, OS commit
`fccde6956371005d1c5b47bd0ba6341f64b37754` ran Nixfmt and
KernelEntryCorrectness pre-commit checks successfully. Commit-msg hooks passed
with one advisory TextWidth warning for a body line over 72 columns; all lines
obey the required 80-column limit. The raw local hook output is
[P-G-os-commit.log](P-G-os-commit.log). No hook was disabled or bypassed.

## Whole-branch and migration provenance

The complete final OS base-to-head series contains only:

```text
0d1df326a5f40719e727f79d5165b5c1552defc4 os: serialize image repository builds and preserve failures
```

The complete final site base-to-head series is empty, with empty final diff and
exact base/head equality. Its sole superseded commit
`950a3a1b901dd9db1f51c7075cd977d675f02dcf` introduced the rejected gate and
had never been published, merged, deployed, released or externally consumed.
The user's exact clarification was: "we shouldnt skip upload after a failed
build... that was all right. it just uploads whatever succeeded."

Under the lead's explicit own-branch correction window, the clean single-commit
range and parent were checked, then `git rebase --onto
9d2ceab013e1e993dec13215df454cf7ae87e587
950a3a1b901dd9db1f51c7075cd977d675f02dcf` dropped only that commit. The
feature ref and worktree remained present; no broad reset, clean or stash was
used. Portal registrations were preserved. Current source/series/status/ref
and own Git worktree registration were verified afterward.

No obsolete approach, follow-up fix, interim compatibility path or superseded
pin/update remains in either final range. There are no repeated dependency,
channel, input or generated-artifact streams. The original clean branch starts
and explicitly selected refreshed OS target are preserved in this evidence.

## Single local OS history refresh

After the user correction was accepted, the lead directed one local-only rebase
onto the exact F-observed staging target already present in the bare clone.
The lead's reaffirmation arrived while that one operation was running; it was
not treated as authorization to run a second rebase.

- Original implemented range (not independently reviewed):
  `ae1f3aa968bad7b36e768bb9defefbea8f5b0b86..fccde6956371005d1c5b47bd0ba6341f64b37754`.
- Refreshed final review range:
  `86360baac0531dc262c59108b6838f942e2b7b4f..0d1df326a5f40719e727f79d5165b5c1552defc4`.
- Original base is an ancestor of the new base. The sole intervening commit,
  `86360baac0531dc262c59108b6838f942e2b7b4f livepatch: distinguish controller warnings`,
  changes only `tools/livepatch/tests/generic-safety.sh` and
  `tools/livepatch/validate-generic-result.sh`. Neither owning wrapper path nor
  its option, hook configuration, catalog, or check dependencies changed.
- `GIT_NO_LAZY_FETCH=1` was used for local object inspection and rebase. No
  fetch, download, source acquisition or remote mutation occurred.
- A single normal `git rebase --onto
  86360baac0531dc262c59108b6838f942e2b7b4f
  ae1f3aa968bad7b36e768bb9defefbea8f5b0b86` completed without conflict, with
  existing hooks active and no skip flags. No new pre-commit evaluation was
  needed or run; original successful hooks apply to the retained source.
- `git range-diff` maps the sole old/new commits with `=`:
  `fccde6956 = 0d1df326a`. Full output:
  [P-G-rebase-range-diff.txt](P-G-rebase-range-diff.txt).
- Stable patch ID for both commits:
  `560d6b3fc87e0d1452a5744cc4be4a396e60c86c`.
- Both exact source blobs in the inventory above match before/after. The new
  head has the selected target as its immediate parent and the worktree is
  clean. Existing shell/guard results were retained without unchanged reruns.

No migrations occur in either old/new feature range or the intervening baseline
change. No obsolete feature history or update stream remains after the refresh.
The lead subsequently reported reviewer0's accepted four-lane final review of
the refreshed range, with no source findings and explicit full-history,
no-migrations, documentation and validation-limit conclusions.

There are no migrations in either package. No migration version was introduced,
merged, released, deployed or externally consumed. The only persisted addition
is an ordinary stable advisory-lock pathname; it is deliberately not unlinked.
There is no data conversion or migration lineage to consolidate. Only the final
OS feature head was later published; no package was merged or deployed. The
rejected site commit was never published or externally consumed. That commit
has been removed from final history rather than retained with a reverting commit.

The OS wrapper and its option description stay in one logical commit because
they describe the same invocation/status contract. P and G share the same small
wrapper and owner. No site commit, parallel copy or interim fixup remains.

## Documentation routing and limits

| Topic | Reader / class | Authoritative home | Evidence / limit |
| --- | --- | --- | --- |
| Always-run hook, `buildRc`, return precedence | Module user / reference | Existing `postRunCommands` description in `options.nix` | Lead writing pass; literal matrix |
| Stable lock inode and descriptor inheritance | Maintainer / implementation rationale | Adjacent comment and guard in `shared.nix` | Actual literal lock/contender checks |
| This execution, exact heads and checks | Lead/reviewer / individual execution | This evidence and session `state.md` maintained by lead | No production execution |
| Deployment/drain and rollback limitations | Operator / prepared session recovery | Accepted `design.md`, compatibility/recovery section | Prepared only; no deployment authorized |

No broader documentation is useful for this narrow correction: existing option
reference and the nearby invariant comment cover lasting behavior without adding
another document. The option text uses existing Nix/doc markup.

The lock protects only wrappers using the guard for the same repository state
directory. It cannot retroactively protect the original unguarded build or
external direct osvm invocations. Always-run hooks and ordinary explicit `exit`
semantics remain unchanged. The unchanged unconditional site hook uploads
whatever succeeded even after a failed build. The new wrapper returns an upload
failure only after a successful build; a failed build keeps its original status.
Rollback requires drained builders/single-owner operation and restores the old
unprotected concurrency and masked upload-failure behavior. Upload after a
failed build remains intentional in both versions.

Only the explicitly approved restricted offline kernel-catalog hook evaluation
ran. No affected Nix module evaluation, confctl build/evaluation, VM/image build,
actual image upload, production read/mutation, input bump, deployment or
integration was performed. Full configuration/host evaluation is an explicit
validation gap. Only OS source-feature publication occurred, under the separate
F2 authorization below.
The original running builder and source session/worktrees were untouched.
Independent final review is accepted. Session lifecycle remains open.

No design deviations remain. Next dependency: the lead owns any further approved
integration or operational step. The pending operational validation is not
replaced by the local shell matrix or completed review/publication.

## F remote metadata — completed reads, then cancelled

The lead assigned a bounded metadata-only freshness check after P+G acceptance,
then cancelled it when the user corrected the upload requirement. Only two
`git ls-remote --symref` SSH calls ran, querying HEAD, master, staging and this
session's exact feature ref. Both returned successfully. SSH used BatchMode,
StrictHostKeyChecking and UpdateHostKeys=no; no host-key writes were requested.

| Exact SSH remote | Symbolic default and tip | Other requested tip | Own feature ref |
| --- | --- | --- | --- |
| `git@github.com:vpsfreecz/vpsadminos.git` | `refs/heads/staging` = `86360baac0531dc262c59108b6838f942e2b7b4f` | `refs/heads/master` = `4658d40f8ca459194b578aa30b0f9bb344cd7ee2` | `refs/heads/2026-12-04-image-builder-startup-failure` absent |
| `git@github.com:vpsfreecz/vpsfree-cz-configuration.git` | `refs/heads/master` = `dfe797fa789b5922e2da25254cfe548ddaedd639` | No staging ref returned | `refs/heads/2026-12-04-image-builder-startup-failure` absent |

These are observed remote tips at the F read, not a later publication-freshness
claim. Local object sufficiency was not investigated before cancellation. No
fetch, source acquisition, ref update, edit, rebase, push, CI observation or CI
launch occurred in F. Local worktrees were clean at their previously recorded
heads. Publication was disallowed at F cancellation; F2 was a separate later
authorization limited to the exact reviewed OS feature branch.

## F2 feature publication — complete

The lead accepted final review and directed publishing only the reviewed OS
feature branch with a normal non-force SSH push. No merge/default change or
configuration publication was authorized. The user's no-source-acquisition
boundary overrode the routine fetch step: fresh exact remote metadata and the
already-proven local target object supplied the bounded freshness evidence.
No fetch, download, source acquisition or further rebase was performed.

- Remote: `git@github.com:vpsfreecz/vpsadminos.git`.
- Published ref: `refs/heads/2026-12-04-image-builder-startup-failure`.
- Exact published/local reviewed head:
  `0d1df326a5f40719e727f79d5165b5c1552defc4`.
- Before push, fresh `git ls-remote --symref` confirmed default/staging remained
  `86360baac0531dc262c59108b6838f942e2b7b4f` and the feature ref was absent.
  Both worktrees were clean at their expected heads.
- Ordinary own-session comparison capture succeeded with explicit
  `--base 86360baac0531dc262c59108b6838f942e2b7b4f`
  `--head 0d1df326a5f40719e727f79d5165b5c1552defc4` using
  `dev-session worktree capture-comparison`.
- First normal push was refused by Overcommit before publication because the
  configuration signature was absent. Inspection found the two recorded
  pre-commit plugin signatures but no configuration signature; the actual
  `.overcommit.yml` blob still matched the original committed blob
  `0eb17a602da38d31799e24454e7582daf7f2ae24`. No source or hook policy changed.
  The reason the local signature was absent is not established.
- Fresh remote reconciliation after that refusal again showed unchanged
  staging and absent feature. Normal `overcommit --sign` recorded the inspected
  configuration signature. No hook was disabled or bypassed, and no new check
  evaluation or source change was needed.
- Retrying the same non-force exact-source refspec succeeded as a new branch:
  `git push git@github.com:vpsfreecz/vpsadminos.git
  0d1df326a5f40719e727f79d5165b5c1552defc4:refs/heads/2026-12-04-image-builder-startup-failure`.
  Local raw output: [P-G-feature-push.log](P-G-feature-push.log).
- Fresh post-push remote read at `2026-12-04T20:12:12.659003+00:00` verified
  feature equality to `0d1df326a5f40719e727f79d5165b5c1552defc4` and staging
  equality to `86360baac0531dc262c59108b6838f942e2b7b4f`. Exact output:
  [P-G-feature-remote.txt](P-G-feature-remote.txt).

Configuration remained clean at its exact original base
`9d2ceab013e1e993dec13215df454cf7ae87e587` and was not pushed. OS remained
clean at its published head. Feature refs, worktrees and registrations were
retained. No repository claim, default-branch mutation, PR creation, CI dispatch,
CI wait, affected-module evaluation, build, production operation, lifecycle
action or cleanup was performed. Automatic CI runs were not inspected, so none
are asserted in this receipt.

## M merge preparation

The lead relayed the user's **"ok, merge it"** as explicit vpsadminos/staging
integration approval, assigned preparation only, and later explicitly directed
one equivalent local rebase. Capacity and own implementer1 identity/roster were
reverified; `dev-session current` printed the bound slug and both identity
environment variables were absent. Current workspace Git/coordination/commits,
repo AGENTS/patch-series policy and full selected runtime guide were read.
Selected runtime: `/nix/store/sgif9rrq4q0ysqzaqzqaag8p7aszcjcm-dev-workspace-0.2.0`;
catalog `sha256:3bf7b85d3fc919703625e311f3ecd93255ae14570414d0cfb4471f0f8449e3ed`.

Fresh read-only canonical SSH metadata found staging/default advanced to
`9e45da2f118d5a41dac891c6d70abb47ba6c4eef`, published feature unchanged at
`0d1df326a5f40719e727f79d5165b5c1552defc4`. Target commit already exists
locally (`GIT_NO_LAZY_FETCH=1 git cat-file -t`), so no fetch/source acquisition
was needed. No shared/default ref was mutated. The lead retains the final
freshness check, feature publication, claim, ff merge and default push.

Refreshed history/equivalence:

- Reviewed old range:
  `86360baac0531dc262c59108b6838f942e2b7b4f..0d1df326a5f40719e727f79d5165b5c1552defc4`.
- Prepared new range:
  `9e45da2f118d5a41dac891c6d70abb47ba6c4eef..81a76e5b3c39d02a03a1c32b72e84f9d842c5202`.
- Dated local backup retained before rebase:
  `refs/backup/2026-12-04-image-builder-startup-failure/2026-12-05-reviewed`
  at exact old head. Published feature ref was not changed.
- Sole baseline commit `9e45da2f118d5a41dac891c6d70abb47ba6c4eef`,
  `livepatch: add IPv6 conntrack fragment offset fix`, touches the existing
  `docs/os/livepatches/6.12.113.md` and nine files under
  `os/livepatches/batches/6.12.113/6/`. Builder directory, `.overcommit.yml`,
  `.git-hooks`, kernel-entry check/catalog and site hook are unchanged. This
  establishes baseline impact on this package, not a new livepatch review.
- One normal local `git rebase --onto <new-base> <old-base>` completed without
  conflict or source edits, hooks active. Complete final feature series has
  only `81a76e5b3c39d02a03a1c32b72e84f9d842c5202 os: serialize image repository builds and preserve failures`.
- Full range-diff:
  `1: 0d1df326a = 1: 81a76e5b3 os: serialize image repository builds and preserve failures`.
  Both stable patch IDs are `560d6b3fc87e0d1452a5744cc4be4a396e60c86c`.
- Independent whole-tree reconstruction: load new baseline into disposable
  alternate Git index, apply only reviewed old binary patch with
  `git apply --cached --binary`, then `git write-tree`. Expected tree equals
  final tree exactly: `07719adff557daf10643ede485d23a136c69310b`.
- Exact retained blobs: shared.nix `c39482a67b5bf4c2883495567133ad4b086a482e`;
  options.nix `ec31f9d03525739cd32b44c02dcffa8c56f35f65`. Final diff remains
  two files19+/3-. No obsolete history, repeated streams or migrations in
  old/new feature ranges; baseline livepatch adds no migration-lineage impact.

Original four-lane [review](review.md), scoped source-literal status/upload,
guard/sentinel, generic/empty-hook, syntax/format and normal hook results are
retained for identical source/check inputs. No tests, broad checks, offline hook
evaluation, module evaluation, build or CI was rerun. Reviewer0 is independently
confirming only refreshed history/equivalence and baseline impact; the original
reviewed range and report remain unchanged. Operational limits still apply.

Prepared detached target (normal `git worktree add --detach`, post-checkout passed):
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-04-image-builder-startup-failure/vpsadminos-merge-target-20261205`.
It is clean, detached at exact `9e45da2f118d5a41dac891c6d70abb47ba6c4eef`,
with canonical common Git `repos/vpsadminos.git` and origin
`git@github.com:vpsfreecz/vpsadminos.git`. Feature is clean at the new head.

Normal Overcommit 0.71.0/Nixfmt 1.5.0 installed environment was reused. The
unchanged configuration was signed through normal `overcommit --sign`; normal
configuration loader validated its signature from the target. Existing
pre-commit, commit-msg, post-checkout, post-merge and pre-push entrypoints are
present/executable. No hooksPath override, skip flag or disabled hook was used.
No hook/signature blocker remains. Lead command environment prefix:

```sh
env GIT_NO_LAZY_FETCH=1 \
  PATH="/home/aither/.gem/ruby/3.4.0/bin:/nix/store/8qb72ka19jnhinyn7rhdj5lib4rg7312-nixfmt-1.5.0/bin:$PATH" \
  git -C /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-04-image-builder-startup-failure/vpsadminos-merge-target-20261205 <lead-owned-command>
```

No GEM_HOME/GEM_PATH override was needed in the validated environment. SSH
metadata used BatchMode=yes, ConnectTimeout=15, StrictHostKeyChecking=yes and
UpdateHostKeys=no. No tool or source was acquired. Configuration remains at
clean original `9d2ceab013e1e993dec13215df454cf7ae87e587` with unconditional
upload; no configuration diff/push. No claims, default mutations, merge, push,
production effects, cleanup or lifecycle actions occurred in M. All feature
refs/worktrees/registrations retained. Target is ready for lead use after
independent confirmation and a fresh remote target check.

### M hook correction and exact-lease feature update

The lead's first feature update attempt from the feature CWD refused in normal
pre-push with a missing configuration signature ([M-feature-push.log](M-feature-push.log)).
No claim/default mutation had occurred. The lead accepted R5's bounded review
of the refreshed range and assigned implementer1 normal trust preparation plus
only an exact-lease feature update, outside claims.

Diagnosis with the exact supplied PATH/no GEM overrides reproduced the missing
signature in both exact feature and detached-target CWDs. Both read the same
canonical `repos/vpsadminos.git/config`; plugin signatures remained present,
while `overcommit.configuration.signature` was absent. Installed Overcommit
0.71.0 reads/writes that same `git config --local` key. The `.overcommit.yml`
blob was identical in both checkouts:
`0eb17a602da38d31799e24454e7582daf7f2ae24`. Current evidence does **not** show
a location-specific trust mismatch; the reason the common key disappeared
after prior successful validation is not established.

Normal `overcommit --sign` from the exact feature CWD restored the inspected
configuration's trust. The normal verifying loader then passed feature → target
→ feature using the exact lead environment prefix above, with identical
computed/stored signature:
`56322b59989cca25153df32fd06e10f9202876b1d325abda1a4b84748836b8af`.
No hook was disabled or bypassed, no policy/source changed, and no new Nix
evaluation or check run was needed. No per-worktree config, hooksPath or GEM
override was introduced.

Fresh reconciliation before update still showed staging
`9e45da2f118d5a41dac891c6d70abb47ba6c4eef` and feature
`0d1df326a5f40719e727f79d5165b5c1552defc4`. Normal pre-push then accepted:

```text
git push --force-with-lease=refs/heads/2026-12-04-image-builder-startup-failure:0d1df326a5f40719e727f79d5165b5c1552defc4 git@github.com:vpsfreecz/vpsadminos.git 81a76e5b3c39d02a03a1c32b72e84f9d842c5202:refs/heads/2026-12-04-image-builder-startup-failure
```

Fresh proof at `2026-12-05T09:22:44.155386+00:00` verified remote feature
`81a76e5b3c39d02a03a1c32b72e84f9d842c5202` and unchanged staging
`9e45da2f118d5a41dac891c6d70abb47ba6c4eef`. Raw update and proof:
[M-feature-update.log](M-feature-update.log),
[M-feature-remote.txt](M-feature-remote.txt). Both worktrees remained clean at
their prepared heads, and trust was revalidated in both exact CWDs **after** the
successful push using the same environment. No active mutating command remains.

The lead accepted the feature-update evidence and closed implementer1's
hook/ref mutation window before acquiring its merge claim. Only evidence text
and reporting followed that boundary; no further Git/configuration/target writes
or checks were started. The lead owns the fresh check, claim, ff merge, default
push and release, and will return to unlocked preparation for hook intervention.
No default mutation, claim, merge, CI campaign, production effect, lifecycle or
cleanup action was performed by implementer1.

### Actual Git-hook context diagnosis after lead merge refusal

The lead acquired claim `662f11ee` and performed the approved ff merge in the
prepared detached target. Git returned zero and target advanced to exact
`81a76e5b3c39d02a03a1c32b72e84f9d842c5202`, but normal post-merge emitted
the missing-configuration-signature error. The lead inspected that output,
did not push, reconciled remote staging9e45/feature81a, then released and verified
its claim. See [M-staging-merge.log](M-staging-merge.log). The target was retained,
never reset/recreated. Implementer1's diagnosis ran outside claims.

At diagnosis entry, both configuration and plugin signature keys were absent
from the shared bare config; only `overcommit.configuration.verifysignatures=1`
remained. Both checkouts were clean at exact81a. The lead reported no config
snapshot/restore/removal/sign/install command between handoff and merge. Its
command was ordinary Python `subprocess.run(["git","merge","--ff-only",head])`
in the exact target, inheriting environment plus GIT_NO_LAZY_FETCH=1,
GIT_SSH_COMMAND with normal SSH options, and the supplied PATH prefix. The
actor/reason for cross-turn common-key disappearance remains unknown.

Bounded reproduction used the **actual Git-dispatched entrypoints**, rather
than relying on the configuration loader. In the retained target, same inherited
environment plus GIT_NO_LAZY_FETCH=1 and exact documented PATH prefix, no
GEM/BUNDLE/RUBYOPT/OVERCOMMIT overrides, stdin `/dev/null`:

```text
overcommit --sign                                           exit 0
git hook run post-merge -- 0                                exit 0
git hook run pre-push -- origin git@github.com:vpsfreecz/vpsadminos.git  exit 0
```

These commands ran at `2026-12-05T09:25:57` through `09:26:00` UTC without
branch/default mutation or remote contact. Normal stored signature remained
`56322b59989cca25153df32fd06e10f9202876b1d325abda1a4b84748836b8af`
after each command. Compact raw statuses:
[M-hook-entrypoints.log](M-hook-entrypoints.log).

Bounded installed `strace` captured exec/file operations without environment
value dumps. All three commands resolve the same user-profile Ruby to
`/nix/store/fk9isw27bmbdkwrchszx1mnv3qgw2kbf-ruby-3.4.12/bin/ruby`
and load only `/home/aither/.gem/ruby/3.4.0/gems/overcommit-0.71.0`.
Git2.54 prepends its git-core path for hooks, but selects the same Ruby/gem.
Normal sign performs `git config --local` writes in canonical common config;
actual hooks read that same signature using git-core/git and do not remove it.
No disappearance was reproduced within this sequence. Local raw traces:
[M-hook-sign.trace](M-hook-sign.trace),
[M-hook-post-merge.trace](M-hook-post-merge.trace),
[M-hook-pre-push.trace](M-hook-pre-push.trace).

The lead can use the identical normal signing + actual-hook sequence in its
**same lead exec cell outside claim**, with its existing GIT_SSH_COMMAND intact.
No additional environment is required. An already-up-to-date merge may omit
post-merge dispatch, so explicit `git hook run post-merge -- 0` supplies the
required actual-hook verification before the lead's push. Required hooks stay
enabled throughout. Any new trust failure returns to unlocked preparation.

No source/hook/policy code was changed, no override/bypass was used, and no
evaluation, product test, build, CI, production, cleanup or lifecycle operation
ran. There are no active mutating commands. Implementer1 returned exact context
and actual-hook evidence to the lead and will perform no more Git/configuration
writes while the lead completes matching-context verification and integration.
