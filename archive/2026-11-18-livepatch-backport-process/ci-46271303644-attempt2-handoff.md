# Staging CI attempt 2: dispatch and failure-only capture handoff

Exactly one failed-jobs rerun was dispatched successfully. This package is
terminal; execution capacity is available. The remote CI run remains in progress
under root's runtime-owned observer, not an implementer watcher.

Remote `refs/heads/staging` was verified as
`36f2e581d38ecff760b6319e88159bbae91ba3fc` before dispatch. Run attempt1 was
completed/failure at that head, workflow `162100852`, `.github/workflows/ci.yml`;
only job `141453976128` failed. No source/workflow change was made.

Exact mutation, executed once with exit0:

```text
["gh", "run", "rerun", "46271303644", "--failed", "--repo", "vpsfreecz/vpsadminos"]
```

Fixed attempt2 API readback verified run `46271303644`, attempt **2**, unchanged
head/branch/workflow, status `in_progress`. Its exact returned job set:

| Job | ID | Readback state/conclusion | Runner |
| --- | --- | --- | --- |
| Run test suite | `141749345161` | in_progress / None | `gh-runner3.int.vpsadminos.org` |
| Build OS and populate binary cache | `141749391492` | completed / success | `gh-runner1.int.vpsadminos.org` |

The successful Build OS record carries its earlier 2026-11-29 start time; the
active test job started `2026-11-30T09:22:19Z`. The failed-jobs command was not
repeated. The returned job set includes the successful record; an initial
single-job expectation was corrected from the already retained API JSON without
another remote query or dispatch.

Run URL: https://github.com/vpsfreecz/vpsadminos/actions/runs/46271303644/attempts/2

Active test job: https://github.com/vpsfreecz/vpsadminos/actions/runs/46271303644/job/141749345161

Root reports monitor operation `a1c7e4d82f3b49a6b5c0d1e7f8923a4b`,
`executionOwner=runtime-ci`, registered for this exact source. No duplicate
watcher or continuing polling was created. There were no active-run queries
after the initial captured attempt2/job metadata.

## Prepared post-terminal capture template

Actual assignment is **runner3**, so root steered the planned runner2 template
to the already established `root@gh-runner3.int.vpsadminos.org` route. Prior
successful root/admin-key known-host use is recorded in
`e1-target-ci-evidence.md:1463` and `state.md:4051–4052`. An offline
`ssh-keygen -F` found the existing FQDN entry at known_hosts line51. No active
runner SSH/authentication/read or trust change was attempted in this package.

The template has seven strict read-only SSH command groups:

- exact two `.drv`/plain/bz2/zst log metadata and hashes;
- immediate existing-file tar stream to local stdout, without a remote archive;
- recursive metadata graph read for the same two original derivations;
- one native decoded log read for each derivation;
- exact regenerated cptofs/mkfs/libc/interpreter content identities;
- selected current Nix sandbox/build/log/resource settings and backing store
  filesystem facts, without a whole config/environment or workload inventory.

Targets are only original image drvs `plwlwza2…` and `w2dfa70…` and their known
tool/context identities. All SSH argv retain strict existing host-key checking,
BatchMode, ten-second connect budget, one connection attempt and per-call exact
FQDN/UID0 assertions. No endpoint is inferred.

Retained build-directory paths cannot be known before the failure. The template
requires a path named in this exact failed job/per-drv evidence and tied to one
of the exact image/output identities before any scoped metadata/read. Missing,
removed or ambiguously owned directories are reported as gaps; there is no
`/tmp`/build-root glob, process scan or unrelated-workload search. Only bounded
selected build/context fields may be read; no whole environment or secrets.

**Execution gate:** root must receive the runtime-owned exact terminal failure
notification and explicitly reassign capture. If the run succeeds, **no runner
scan occurs**. Head/workflow/job/runner mismatch stops capture. No template is
automatically scheduled or executed, and it grants no service/job/store/GC-root
mutation, cancellation, build, image/VM execution, merge or deployment.

Template JSON: `/home/aither/workspace/ai/vpsfree.cz/work/2026-11-18-livepatch-backport-process/.ci-rerun-46271303644.i7k3tsxp/runner3-post-terminal-capture-template.json`
SHA256 `fa189701906c080dd8d358e96c24940d6166bf823771de87a742d36ccd69ea11`.
Exact rendered argv and intended local output names are also in
`runner3-post-terminal-commands.NOT-EXECUTED.txt`.

## Receipts and terminal boundary

Raw packet `/home/aither/workspace/ai/vpsfree.cz/work/2026-11-18-livepatch-backport-process/.ci-rerun-46271303644.i7k3tsxp` is Git-ignored/untracked. Exact API/dispatch argv/statuses and
full returned metadata are retained. Key hashes:

| Receipt | SHA256 |
| --- | --- |
| dispatch-intent.json | `4fdd0f30d528394f4fe94af5e4a220029b0036bbaef28e492ba3edf9a767a76f` |
| dispatch-result.json | `697ce650848100a5d46f47dc4d59e95e91fc2260c6c5f959fd2ddde838f0d3d2` |
| attempt2-summary.json | `c36c684ff3ad06cb8bf86d47a4bf6d0b59055cbf322ebf7ab32f95b2304d814d` |
| runner3-post-terminal-capture-template.json | `fa189701906c080dd8d358e96c24940d6166bf823771de87a742d36ccd69ea11` |

All local source calls/subprocesses are terminal, including dispatch `3193ed`,
fixed readback `91f9c8` and retained-result interpretation `cc86cb`. No runner
read, service/job/store mutation, cancellation, merge or deployment occurred.
This receipt was retained 2026-11-30T09:29:47.544481+00:00; root owns further CI observation
and any terminal failure capture reassignment. Capacity is released.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-18-livepatch-backport-process/
