# Image-builder startup and failure propagation

Architect0 owns this brief; the lead accepts package releases and assigns edits.
This is a prepared correction, not authorization for builds, retries, production
changes, publication, integration or session lifecycle actions.

## Scope and evidence

Preserve completed image/watchdog work. SSH authentication is resolved by the
user and excluded. Correct only this builder's shared-state ownership and failed
build/upload reporting; do not introduce a new image-build framework.

The user clarified: "we shouldnt skip upload after a failed build... that was
all right. it just uploads whatever succeeded." Preserve unconditional site
upload after an attempted build, including a failed build. This supersedes and
withdraws the earlier configuration-gating design and its acceptance. The final
deliverable contains no site configuration change.

Identity: `dev-session current` from this session directory prints
`2026-12-04-image-builder-startup-failure`; both identity environment variables
are absent, consistent with the trusted thread binding. Source and current
sessions are ordinary: their exact private sensitivity records are absent in
the readable runtime directory `sensitive-sessions/vpsfree.cz-8a2a555cb2f65b33`,
and source portal has no sensitive marker. Source records/worktrees stay read-only.

Reuse source `work/2026-12-01-vpsadminos-nixpkgs-2611/design.md`, image-builder
checkpoint at lines 11–89, and implementer0's new L evidence. No repeated host
reads or execution were performed by this architect.

Proven causal chain for the latest failed manual invocation:

1. An existing systemd builder started at 20:22:48 CET. MainPID1611214 owns
   osvm1611218, six virtiofsd processes and QEMU1611331 in the same service cgroup.
   The six exact PID-file inodes have live write locks; they are not stale files.
2. The service and later manual wrapper use different store generations but the
   same repository state, persistent disk and `62297666c0efd5ca` socket namespace.
   The original service uses kernel6.12.118; the failed manual uses6.12.120.
3. Manual virtiofsd startup failed with PID-file lock EAGAIN. Its QEMU1613074
   then failed to connect to the missing vmSharedDir pathname and exited1.
   Original connected UNIX sockets remain in the kernel while their six pathnames
   are absent. The subsequent closed-stream exception is a consequence of failed
   startup/resource closure; it does not identify Ruby as the original cause.
4. Installed `Machine#cleanup` unconditionally unlinks the shared pathnames;
   the failed manual script's ensure invokes cleanup. `Shell#prepare` also
   unlinks a common shell path, and virtiofs startup opens fixed log names.
   This proves unsafe cross-invocation preparation/cleanup capability.
5. The wrapper unconditionally runs postRunCommands after osvm failure and then
   returns buildRc. The configured unconditional rsync intentionally publishes
   whatever images succeeded, even when the overall build failed. Returning only
   buildRc masks an upload failure after build success; that status loss is the
   propagation defect being corrected.

The exact historical first socket-unlink actor is unproven without audit data.
The overlap explains the latest lock contention; it does not prove the reason
for every weekly failure reported since November14. The original build reached
`build-image-repository-vpsadminos` and had recent disk writes. Do not label it
abandoned or interrupt it. See [L-lock-owners.md](L-lock-owners.md) for the exact process/inode/progress
receipt and [L-remote-commands.txt](L-remote-commands.txt) for read commands.

## P: failure propagation — accepted for implementation

Owner: implementer1; lead retains P and G as one narrow vpsadminos package
with exclusive shared.nix/options and index/commit ownership. The same owner
removes the superseded unpublished site commit and supplies clean-history proof. Dependencies:
ordinary initial tracking committed; own worktrees and active hooks prepared by
lead. No dependency on unresolved historical unlink attribution or G runtime.

Exact editable files:

- Own vpsadminos worktree, based on `ae1f3aa968bad7b36e768bb9defefbea8f5b0b86`:
  `os/modules/services/misc/build-vpsadminos-container-image-repository/shared.nix`
  (`buildScript`, current lines116–132) and `options.nix` (`postRunCommands`,
  current lines157–164).
- No final vpsfree-cz-configuration edit. Restore its own branch to the original
  `9d2ceab` range by removing only the owner's superseded unpublished gating
  commit `950a3a1b`, under the lead's assigned history-correction window. Preserve
  the original `cluster/cz.vpsfree/machines/build/config.nix` rsync hook and all
  unrelated content. Report exact base/final heads and empty final diff.
- Compact check evidence in this session; no application test framework,
  dependency/input update or new option required.

Preserve the documented always-run postRunCommands contract. Keep `buildRc`
visible to that hook. After an ordinary hook return, capture its last command's
status immediately. If buildRc is nonzero, return that original build status;
otherwise return the hook status. Empty hook must yield success after a successful
build. Do not add blanket `set -e` which would skip failure hooks. Deliberate
`exit` inside arbitrary hook text retains normal shell semantics; do not add a
new shell isolation contract for this incident.

Leave the owning site hook's rsync unconditional and preserve its arguments,
SSH selection and source/destination. A failed build still runs it, publishing
whatever succeeded. Document buildRc and returned status precedence in the
existing option description, retaining always-run behavior. No credential or
authentication change. A wrapper rejected before a build begins because another
invocation owns the lock must still perform no build, hook or upload.

Acceptance and quick checks (all local, no production effects):

- Use actual source wrapper/hook literals with explicit substitution of the few
  Nix path expressions into disposable command stubs. Fail on unexpected markers
  or unresolved interpolation; do not hand-copy the control flow into a test.
- Build0/rsync0 returns0; build0/rsync23 returns23; build17/rsync0 still invokes
  rsync and returns17; build17/rsync23 still invokes rsync and returns17. Assert
  exactly one upload-stub call after each attempted build and unchanged rsync
  arguments. A separately failing generic hook also runs after build17 without
  replacing17. Build0 with empty hook returns0. Check argv forwarding unchanged.
- Stub every external command, use a temporary state/repository, and record
  commands/results and tested heads. `bash -n`, Nix formatting/parsing where
  already available, `git diff --check` and declared hooks. No Nix evaluation,
  realization, downloads, VM or network publication. Stop if a tool requires them.

This narrow local matrix verifies shell behavior, not Nix module evaluation or
an actual image upload. Update only affected source-literal checks/evidence;
reuse unchanged guard evidence. Retain the completed OS source unless this
correction exposes a concrete defect. The superseded site commit and old
gating-based review packet are not final deliverables. Supply cleaned complete
ranges and corrected evidence for independent final review after normal hooks. Full host build/deployment remains unperformed and
requires a separately authorized operational step.

## G: same-repository exclusion — accepted with P, implementer1

Use the existing wrapper in the same `shared.nix`; no generic osvm rewrite is
needed to prevent this builder's collision. One stable per-repository flock file
inside `stateDir repoName` must be acquired nonblocking before osvm or any shared
cache/log/repository preparation. Creating the state directory and opening this
lock are the only required pre-lock mutations. Fail directory/open/lock errors
immediately; contenders return nonzero with a concise busy/lock diagnostic and
must not execute the VM, hook or resource cleanup.

Hold the descriptor for the whole wrapper, including osvm ensure cleanup and
postRunCommands/publication, then rely on descriptor closure. Do not unlink the
lock file: replacing its inode can admit concurrent owners. Use the existing
Nix util-linux flock package and shell idiom; retain inherited child ownership
so surviving children do not release protection prematurely. No PID registry,
lease service, stale-lock deletion, background cleanup or automatic kill.

This serializes direct manual commands and systemd for the same repository,
including different generated wrapper versions after both use the guard.
Distinct repository state directories remain independent. It does not guard old
already-running wrappers or direct external osvm calls. Do not change the existing
service postStop cleanup or widen its glob as incidental cleanup work.

P and G edit the same small wrapper. Lead accepted one combined package owned
by implementer1, with sole application file and index/commit ownership; the
same owner removes the superseded site change. No second editor or parallel
wrapper copy is required. Architect0
remains available for technical clarification; lead accepts completed evidence.

G acceptance: held same-repository lock prevents every stub side effect and
preserves sentinel socket/log/disk contents; release permits one invocation;
different state directories proceed independently; lock is still held through
post-run; failures cannot leak an unowned lock pathname deletion. Use actual
wrapper literal, temporary files and local stubs only. No QEMU/virtiofs daemon
or real build is required. Add these cases to P's compact harness, keep normal
hooks and report exact status/error and affected-file inventory.

## Compatibility, recovery and release limits

No image format, schema, API or guest contract changes. Always-run hooks and
unconditional site upload remain compatible. The new wrapper works with the
unchanged site hook and reports an upload failure after successful build; a
failed build retains its original status after upload. No site-hook change,
new option or coordinated node rollout is needed. A future configuration input pin
must follow its channel tooling; do not prepare a broad input upgrade here.

The new lock cannot protect the still-running original process retroactively.
Before any separately authorized deployment/retry: establish that the original
build and all exact children have completed, or obtain an explicit owner-approved
stop/recovery plan; reconcile its output and uncertain upload effects. Preserve
its disk and repository. Do not remove active .pid/.sock files or delete the new
lock as recovery. A quiet state plus newly installed guarded wrapper is required
before claiming protection. Record actual service/system/store identities and
validation results if deployment is later authorized.

Rollback is a wrapper-source rollback, with no persisted-data migration;
perform it only after draining active builders. Old code removes concurrency
protection and again masks upload failures after successful builds, so retain
the operational single-owner restriction. Upload after a failed build remains
intentional in both versions.
No retry, kill, lock deletion, build/evaluation, source acquisition, deployment,
publication or default-branch integration is authorized by this brief.
