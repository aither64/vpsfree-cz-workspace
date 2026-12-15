# Image-builder startup and rsync failure

The user explicitly requested a new session for this issue with provider
`codex-lb` and Full team with five implementers (`delegated_5`). Continue the
diagnosis and prepare the smallest corrective changes. Read the new session's
identity, workspace procedures and repository guidance before work. Keep this
source session and its retained worktrees read-only.

## User report

On build.vpsfree.cz as root:

```console
build-vpsadminos-repository-vpsadminos nixos-26.11 nixos-26.11-impermanence alpine-3.25
error: stream closed in another thread
(root@images.int.vpsadminos.org) Password:
rsync error: received SIGINT, SIGTERM, or SIGHUP (code 20)
```

The command exits very quickly without an apparent VM. The user found the same
error in weekly rebuild logs since November 14 at least. This is the earliest
reported occurrence, not proof of the first broken revision. The user also asks
why rsync authentication fails.

`GLI_DEBUG=true` binds the exception to installed osvm 26.05.0:

- `/nix/store/7jysx5wy1m4krimcj9bhjnmfna0xkgjm-ruby3.4-osvm-26.05.0/lib/ruby/gems/3.4.0/gems/osvm-26.05.0/lib/osvm/shell.rb:332`, `IO#wait_readable` in `accept`.
- Through `Shell#wait`, `Machine#wait_for_boot` at machine.rb:472.
- Generated `/nix/store/dm4khlqwhzlrc1prs53bfiiidydyr3ms-build-vpsadminos-repository-vpsadminos.rb:18`.
- CLI `/nix/store/8zdnn7dxqb3d6k93gypkb317abaccpgy-osvm-26.05.0/bin/osvm`.
- Ruby `/nix/store/gwf0a88s0h4jnb91h5mviyb1nxvi1431-ruby-3.4.12`.

## Established read-only findings

Architect0 read the exact installed wrapper and existing build-host logs at
19:28 UTC on December 4:

1. Installed wrapper `8ps...` invokes the exact CLI/generated Ruby above.
2. Latest machine log at 20:25:58 +0100 shows QEMU PID1613074 exited1 immediately.
3. Console reports inability to connect to
   `/var/lib/build-vpsadminos-repository/vpsadminos/62297666c0efd5ca-fs-vmSharedDir.sock`
   because it does not exist.
4. All six latest virtiofsd logs at 19:25:57Z report failure creating their
   exact `.sock.pid`: `Resource temporarily unavailable (os error 11)`.
5. The missing shared-filesystem socket and QEMU exit precede the closed-stream
   exception. The final already-running read proved the locks have live owners:
   service MainPID1611214 was activating/start since20:22:48CET; virtiofsd
   PIDs1611282/83/86/91/94/98 hold WRITE FLOCKs on all six exact PID files,
   created20:22:49. QEMU1611331 also holds READ locks on the same sda.img.
   Process lineage, original invocation progress and socket-unlink ownership
   remain unproved. Do not delete these live PID files or kill their holders.
6. The wrapper saves `buildRc`, then **unconditionally** invokes
   `rsync -av --delete -e <explicit ssh> repository/ images.int.vpsadminos.org:/srv/images/`,
   then exits with `buildRc`. This explains the upload attempt after VM failure.
7. SSH authentication cause remains unresolved. Local-only `ssh -G` reports
   root/22, BatchMode=no, IdentitiesOnly=no and default identity files; wrapper
   supplies no explicit identity. `/root/.ssh/id_rsa` exists with mode0600;
   contents were not read. No agent/server acceptance/policy evidence is held.
   The password prompt proves noninteractive authentication did not complete;
   rsync code20 records interruption, not the underlying authentication cause.

Architect0 has stopped, and all owned commands are joined. Originals remain
under the exact build state directory as `builder-vpsadminos-{console,log,shell}.log`
and six `builder-vpsadminos-fs-*.log` files; fixed names may be overwritten.
No raw download was made before handoff. The final exact facts and full installed
paths are saved atop the source session's `design.md`. Owning wrapper source is
`os/modules/services/misc/build-vpsadminos-container-image-repository/shared.nix`.

Read the source session's current `design.md` for the architect's final
checkpoint, exact evidence paths and any completed read that raced the handoff.
Inspect saved partial effects before retrying. Do not repeat already completed
source/log reads merely to reconstruct the same evidence.

## Next questions and limits

- Bind the established live virtiofsd/QEMU lock owners to their launch context
  and progress using bounded read-only evidence. Preserve live unrelated builds.
- Inspect the wrapper's explicit SSH options and intended upload identity using
  public metadata/configuration; never read private keys or dump credentials.
- Prepare the smallest correction for the proven cause and failure propagation.
  Avoid replacing this narrow diagnosis with a new image-build framework.
- No build retry, VM launch, evaluation, source acquisition, process kill,
  lock deletion, image publication or production deployment has been performed
  or approved as part of this diagnosis. Prepare concrete fixes and validation
  before requesting any production action that needs approval.
- The user dislikes unnecessary permission gates, reruns, full-CI waits and
  overly short test deadlines. Reuse scoped evidence; no blanket CI campaign.

## Related completed work

All four previously requested changes are already in vpsadminos staging at
`ae1f3aa968bad7b36e768bb9defefbea8f5b0b86`: NixOS 26.11 container support,
selector simplification, static Go/386 sysinfo helper, and watchdog dispatch
timeout120→300. Eight image tests and RSpec passed; helper integration330/330
passed; unchanged watchdog local reproduction9/9 passed. The old e652 main CI
finished111/112 with only the old watchdog timeout failure. These changes do
not establish the cause of the image-builder failure reported since November14.
Do not reopen their completed investigation or await unrelated staging CI.

Source session:
`/home/aither/workspace/ai/vpsfree.cz/work/2026-12-01-vpsadminos-nixpkgs-2611`

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/

Broader host/provider/CONFIG port work remains parked in that session. The user
authorized this new session for the image-builder issue, not takeover, archival
or deletion of the previous initiative, a new staging merge, or image publication.
