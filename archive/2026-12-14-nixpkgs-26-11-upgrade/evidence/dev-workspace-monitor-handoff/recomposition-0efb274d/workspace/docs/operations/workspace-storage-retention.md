# Workspace storage retention

Archive deletes uncommitted checkout files and keeps committed Git heads. Its
tracking projection retains Markdown and portal.yml; commit project work and
write useful summaries before archiving. Historical Git objects and branches
remain available, but revival does not restore uncommitted changes from new
archives. Predecessor archives retain their recorded policy until compacted.

Tracking ignore rules apply below each immediate session directory in work/ and
archive/. This lets private `.git/info/exclude` entries exclude sensitive session
roots and all their records. Broad directory negations such as `!/work/**/`
override those private exclusions and must not be restored. Ordinary sessions
still expose direct and nested Markdown and portal.yml while ignoring raw files.

Additional workspace checkouts exclude work/ and archive/ through Git sparse
checkout. The registered shared checkout still contains session tracking. Nix
package and check inputs filter out those directories. Git archive exports use
.gitattributes; Nix Git fetches can also select `exportIgnore=1` to avoid copying
tracking into the initial flake source.

## Active build and test data

Aitherdev runs regular Nix garbage collection. Before relying on an output for
later testing, copying, deployment or rollback, protect its closure with a
registered GC root on the machine/store where it is needed. A local root does
not protect a remote store. Printed store paths, Git pins, Markdown references,
`.drv` files and arbitrary symlinks do not prove that output closures are rooted.

Prefer creating roots as part of the build, using
`nix build ... --out-link "$root_prefix"` or the repository's
`nix-build --out-link` equivalent. Use a unique absolute session/attempt prefix
and enumerate every produced link and output: multiple installables or outputs
can append suffixes. A build with `--no-link` needs an explicit protection plan
before its outputs are used later; avoid a gap between building and rooting.

For an existing exact output, use
`nix-store --realise --add-root "$root_path" "$output_path"` with the actual
output path, not its derivation, a unique absent root path and the correct store.
This mutates the root registry and can substitute missing paths; it is not a
read-only check. Check success, resolve each root to the expected existing store
output, and verify registered protection with
`nix-store --query --roots "$output_path"`. An existing symlink alone is
insufficient. Verify protection for every required output, including build links.

Keep roots at stable, owned paths outside the Nix store, for example beneath the
shared `work/<slug>/gcroots/<attempt>/`. Keep root links and raw data Git-ignored
and untracked. Do not reuse a shared default `result`, overwrite an older attempt's
still-needed root or rely on a temporary directory that can be cleared separately.
Do not move a registered link without first creating and verifying its replacement;
its registration still points to the original location.

In existing session state or a linked Markdown record, inventory roots and sizeable
build directories, unpacked trees, VM/test images and other temporary data,
including failed, cancelled, superseded and abandoned attempts. Record the owning
session, exact machine/store, root and output paths separately, purpose/current
consumer, retention reason and concrete release condition. Paths should identify
the owner and attempt, but a date or name alone proves neither ownership nor safe
deletion. Preserve sensitivity and secret-handling rules.

Reassess after an attempt ends, a retry supersedes it, required copying, deployment
or verification finishes, and before handoff or a work pause. Preserve compact results,
exact revisions, commands and necessary failure/recovery evidence, then remove
unneeded owned data and roots promptly. Do not defer routine cleanup to session
archive or host fallback retention. Retain data only for a named diagnostic, active
consumer, retry, rollback or unfinished recovery, with the remaining condition
recorded.

Before removal, confirm exact ownership and that commands, runners, guests and
mounts no longer use the paths. Where native teardown is authorized, use it and
confirm completion; a failed check or uncertain command outcome does not prove
quiescence. Leave uncertain or shared resources intact and record the blocker.
Remove only obsolete owned root links and disposable paths. Never delete
`/nix/store` paths directly, sweep shared `/tmp` or global roots, touch peer
resources or invoke lifecycle/private cleanup helpers. Nix GC can reclaim newly
unrooted store data later. Artifact cleanup grants no authority to stop, archive
or delete a session, stop registered services or override another recovery contract.

If a root is missing or an output has disappeared, recover, substitute or rebuild
from recorded inputs through the ordinary workflow and reverify before relying on
it. These instructions do not make existing data automatically eligible for deletion.

## Explicit maintenance

After deploying a runtime with archiveRecoveryPolicy 3, preview local cleanup:

```sh
bin/compact-session-storage \
  --workspace /home/aither/workspace/ai/vpsfree.cz \
  --runtime /home/aither/.local/state/dev-workspaces/profile \
  --authority /run/user/1000/dev-workspaces/vpsfree-cz/authority
```

Add --apply to perform the same selection. Use --recovery-only or --tracking-only
to limit the operation. The default state root is the user's XDG state directory
under dev-workspaces; --state selects disposable state for tests.

The script skips active tracking, busy sessions, unfinished lifecycle journals
and pending tracking sync. It takes the package transition and session locks.
Completed session-creation records (`SLUG.creation.json` with the matching slug
and `state: ready`) remain as historical metadata and do not block cleanup.
Incomplete, malformed or mismatched creation records still block that session;
a completed creation record never overrides an unfinished lifecycle operation.
Completed recovery inventories become committed-head metadata before their old
file/index payloads are removed. Git branches and committed objects remain.
Cleanup is irreversible for uncommitted files; there is no backup or artifact
store. Rerunning finishes leftover payload removal.

Historical tracked-file removals belong in an ordinary reviewed workspace
commit. They do not rewrite history. Do not run tracking cleanup on shared master
until that change has integration approval; recovery-only cleanup is independent.
Revival requires tracking edits to be committed before it accepts the cleaned
archive. Pending tracking transitions must finish before cleanup. Use the authority
directory of the registered workspace; a different path does not exclude its
lifecycle commands. Markdown links to removed raw artifacts remain historical
links.

Inspect coordinator storage using the selected runtime:

```sh
workspace-host coordination gc --dry-run --json --sizes
workspace-host coordination gc --dry-run --json --expire-unused
workspace-host coordination gc --apply --json --expire-unused
```

Unused preparations and orphan grace last 24 hours. Explicit expiration can
retire old unused leases sooner. Live jobs, reservations, recovery journals and
explicit holds retain their dependencies. Run ordinary Nix GC after root
collection to reclaim store data, and compare df before/after. Never delete
store paths directly. The runtime coordination guide owns the detailed policy.
