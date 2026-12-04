# Alpine 3.25 implementation and final review packet

Status: implementation, quick checks, independent final review and exact-head
focused image verification passed. Disposable test state is cleaned up. Lead owns
approved integration; this record does not claim integration or deployment.

## Exact source and scope

- Repository: `git@github.com:vpsfreecz/vpsadminos.git`; target `staging`.
- Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-04-alpine-325-image-build/vpsadminos`.
- Branch: `2026-12-04-alpine-325-image-build`, registered by `dev-session`.
- Base: `7d55f313f9cfbc84105a6d9a7fccb8aa6f592803` (fresh fetched `origin/staging`).
- Final head: `b4f6f48ab984041e555e9f9fa7fd1d5eb894c246`.
- Final tree: `a5f2e8ba4ad92c98b4f8379d7dd4a893d20c7ca6`.
- `flake.lock` SHA256: `5b89eee2a3790a7b91590966f4db3c66a0ec77b81d29a43876a6753eb4b60627`.

Changed files: exactly `image-scripts/images/alpine-3.25` (new symlink, Git
mode `120000`, content `alpine`) and `os/configs/image-repository.nix` (retain
3.24 as an empty entry; add 3.25 with both tags). Diffstat: 2 files, 3 insertions,
1 deletion. Shared helpers, builders, tests, workflows, pins and docs unchanged.
The working tree and index are clean.

Fresh `git ls-remote origin` proves feature head equality with the final head;
remote `staging` remains at the recorded base. Portal comparison captured for
the exact base/head range with `dev-session worktree capture-comparison`.

The complete base-to-head series contains one logical commit:
`b4f6f48ab984041e555e9f9fa7fd1d5eb894c246 image-scripts, image-repository: add alpine-3.25`.
There are no obsolete approaches, fixup/WIP commits, repeated update streams,
dependency/channel updates, migrations or transitional compatibility paths.
An initial commit `ed4b804193c5e44fa8615c40d769bb301a96bf9f` was amended before
publication only to wrap the message to satisfy the hook without warnings;
its tree is identical to the final tree. No code change or rebase followed the
passing quick checks. Both final pre-commit and commit-message hooks passed.

## Bounded quick checks

Commands run from the worktree root on the final source tree:

| Check | Result |
| --- | --- |
| `readlink image-scripts/images/alpine-3.25` and `git ls-files -s image-scripts/images/alpine-3.25` | `alpine`; mode `120000`, blob `0120374ca258b5d9434e3e1d3c5d839cf00eb946` |
| `git diff --cached --check`; final `git diff BASE --check` | Pass |
| `bash image-scripts/bin/config image show alpine-3.25` | `BUILDER=fedora`, `DISTNAME=alpine`, `RELVER=3.25`, `ARCH=x86_64`; vendor/variant/data defaults unchanged |
| `bash image-scripts/bin/config image list` (bounded Alpine filter) | New 3.25 and all old 3.20–3.24 entries present |
| `nix eval --impure --json --expr '(import ./os/configs/image-repository.nix { config = {}; pkgs = {}; lib = {}; }).services.osctl.image-repository.vpsadminos.images.alpine'` | `{"3.20":{},"3.21":{},"3.22":{},"3.23":{},"3.24":{},"3.25":{"tags":["latest","stable"]}}` |
| `nix develop --command bash -c 'overcommit --sign && overcommit --sign pre-commit && nixfmt --check os/configs/image-repository.nix'` | Pass; required hook configuration/plugin trust established in repository environment |
| `./test-runner.sh ls 'image-scripts/test@alpine-3.25'` | Pass, exactly the requested case discovered; no VM or kernel build |
| `nix develop --command git commit --amend -F /tmp/2026-12-04-alpine-325-image-build-commit.txt` | Nixfmt, KernelEntryCorrectness, SingleLineSubject, TextWidth, TrailingPeriod all pass |
| `nix develop --command git push -u origin 2026-12-04-alpine-325-image-build` | Pass; feature branch published, no PR created |

Discovery used prebuilt runner wrapper output
`/nix/store/2324pdf9c4g4h2zfn9jlaxhm00zhh5rb-test-runner`.
Discovery built only small runner/source wrappers, without starting a VM. The
later exact-head focused image result is recorded below.

## Compatibility, documentation and history assessment

Acceptance matches the architect-owned [brief](design.md). This additive entry
changes future image selection while preserving old explicit versions and
existing containers. No API, protocol, schema or persisted format changes; no
coordinated node update is needed. Rollback restores tags to 3.24 and withdraws
the new source entry, without downgrading existing containers. No consequential
design deviation occurred.

Documentation inventory: image maintainers / existing feature and build
reference / `image-scripts/README.md` and `tests/all-tests.nix` / checked against
the unchanged shared-builder and automatic-discovery mechanism. No project
documentation edit is useful for this conventional release addition. Session
intent, availability evidence and compatibility are in [design.md](design.md);
individual command results belong in this record and lead-maintained state.

Upstream release/mirror/archive checks were performed by architect0 and are
recorded in design.md: official 3.25.0 release, configured mirror HTTP 200,
static apk 3.0.11-r0 layout and key compatible with unchanged helper. These do
not replace an actual focused image build/test.

## Environment and next verification

Initial `dev-session worktree add` created and registered the exact worktree/base
but returned failure from an Overcommit post-checkout signature gate. Inspected
effects: correct branch/base, clean worktree, manifest registration present.
Read `.overcommit.yml` and custom hook, then signed in `nix develop`; no hooks
were disabled or bypassed. Subsequent commits and feature push passed normally.
This is covered by the existing reusable note
[Overcommit and Nix](../../notes/vpsadminos/2026-06-03-overcommit-nix-env.md).

`report_to_lead` rejected this member with “This caller is not an active team
member in this workspace.” Identity and retained roster were verified; lead
authorized the documented `dev-session team assign --from implementer0 --to lead`
fallback. No team/runtime settings changed.

After final independent review, lead should observe automatically started
exact-head image CI if present and accept its focused coverage to avoid duplicate
work. Publication launched these existing push runs at the exact final head
(initial observation: queued), both attempt 1:

- Image workflow `163131325`, run `47312791336`:
  <https://github.com/vpsfreecz/vpsadminos/actions/runs/47312791336>.
- General CI workflow `162100852`, run `47312791341`:
  <https://github.com/vpsfreecz/vpsadminos/actions/runs/47312791341>.

Both queued runs were later completed/cancelled by the lead without executing
steps. Runtime monitor registration refused without submission; lead selected
one local focused run after final review, using the monitor skill's fresh native
Luna/low fallback. No workflow was manually dispatched and no duplicate image
test ran. The focused command is:

```sh
./test-runner.sh test image-scripts/test@alpine-3.25
```

Canonical cwd and tested revision are above; use the unchanged locked inputs,
normal binary cache/substitution and installed dev-session-monitor workflow.
The image test requires network package downloads and a 24 GiB guest; it builds
the image and invokes standard osctl-image tests. Retain the build/test output,
not discovery alone. Stop after one passing focused result. Watcher only runs or
observes the exact check and returns evidence; implementer0 owns diagnosis/fixes.
Stop and escalate an unexpected local kernel build to inspect missing cache
identity. This release alone does not justify a kernel build or test/workflow
changes. No broad suite or manual workflow dispatch is needed.

No integration target checkout was prepared by implementer0; lead prepared its
clean hook-ready target and owns the claim/merge driver. No resource claim is
held by implementer0.

## Actual focused verification and cleanup

Final review accepted the exact base-to-head range without findings; see the
lead-owned [review record](review.md). The single focused local run passed with
exit status 0 on `b4f6f48ab984041e555e9f9fa7fd1d5eb894c246`, completing at
2026-12-04 10:44:14 UTC. Runner elapsed time was 1715.7 seconds. Main log confirms
`1 tests successful`; the machine-shell log confirms the Alpine image build
returned `build_status=0` and `15 tests run, 15 succeeded, 0 failed`. The executed
image command explicitly set `OSCTL_IMAGE_VPSADMINOS_REV` to that full head.

Actual runner invocation was `./test-runner.sh test --state-dir
/tmp/os-test-alpine325-b4f6f48ab image-scripts/test@alpine-3.25`, with pipefail and
tee preserving the result in [the main log](alpine-325-focused.log). Native
watcher `alpine325_verify` reported its sole command session `60479` complete
with no operation-owned sessions/cells running; lead accepted this evidence.
No retry, timeout change or source change was needed.

Final source/input identity remains the recorded clean final head and unchanged
`flake.lock` SHA256 above. Actual immutable test inputs were:

- Test JSON: `/nix/store/8clz13rc5s2ayawh36xjwfnr2qd75ghb-os-test-image-scripts-test-alpine-3.25.json`.
- Shared host source: `/nix/store/lghxmbb3zpis1dpxkihvmm83h469hmih-source`.
- System: `/nix/store/m637miqvbcnj1w6wdq7mi4q7aglqi4ks-vpsadminos-system-vpsadminos-26.05.git.b4f6f48`.
- Kernel: `/nix/store/kgqjdx7ll88babnbihrk8915y2mhn5yq-linux-6.12.120/bzImage`.
- Initrd: `/nix/store/asjp51w655qfz0d3lda6fxm6bp8d9cha-initrd/initrd`.
- Squashfs: `/nix/store/g7nvs7x0qp5wg0gcgikp1yjhddym4kpa-squashfs.img`.

Retained untracked compact evidence: main log, [machine terminal excerpt](alpine-325-machine-terminal.log)
and [machine lifecycle log](alpine-325-machine-lifecycle.log). Their SHA256 values
are respectively `06c64ed50d231651169d6439c13173d9fbf287c806343fc7c31308c5b2b54909`,
`26cd6736cb9c54c6caac92e5aeafaf5ee7cb1c38053304427132cb0f81618b49`, and
`57fa17c0ef1381f006c4db8fd30a10d0726d292c5c75c9043017a7cf5031a44a`.

Native test cleanup completed first: machine log records orderly stop,
`qemu_exit STATUS: 0`, `kill SIGNAL: NONE`, and `destroy` at 10:44:14 UTC. Default
test cleanup removed managed disks/shared state, as documented in
`docs/os/testing.md` and implemented by `OsVm::Machine#destroy`. The test result
file was `expected_success`. Verified original runner/executor/QEMU/virtiofs PIDs
absent, and a `/proc` reference scan found no open files/cwd/root references or
mounts within the exact state directory. No uncertain effects remained. After
retaining logs, removed only the residual `/tmp/os-test-alpine325-b4f6f48ab`
directory and verified its absence. No feature refs, source, index, other test
runs or session lifecycle state were changed.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-04-alpine-325-image-build/>.
