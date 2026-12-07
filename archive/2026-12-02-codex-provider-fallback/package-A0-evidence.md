# A0 reconciliation preflight evidence

Status: A0 committed and published; exclusive source/index/commit/publication
window released to the lead. Independent review of the composed intended branch
remains lead-owned. No live action performed.

## Source and ownership

- Brief: [design.md](design.md#a0-correction-release-unavailable-startup-observation-must-not-occupy-runtime-ex),
  section beginning at line 2720.
- Repository/worktree: `worktrees/2026-12-02-codex-provider-fallback/dev-workspace`.
- Branch: `2026-12-02-codex-provider-fallback-a0-preflight`.
- Exact base: `c94fc0d88154f8b7c2077f679e5e49ed63f97650`.
- Exact A0 head: `31aa36867f629327fc0abf6d17cb87f9d78a8973`.
- Tree: `af56304a1452016e2b29cb9b8abd8b0936b17b19`.
- Initialization started from clean `2026-12-02-codex-provider-fallback-add-readers`
  at `ed817bcb5d933c32821f573d0de5dfcc445f1b48`; the successor was created at
  canonical c94. Old refs and foreign checkouts were preserved. Initialization
  release was delivered to the lead under message
  `b55926d3-cba2-4549-81f4-4fd637a6ec7a`.
- Owned changes: `portal/internal/web/server.go` and
  `portal/internal/web/server_test.go` only; 322 insertions, 84 deletions,
  including factoring existing candidate checks and sharing the existing fixture.
- Tested owned Git blobs: `server.go`
  `ab4cb3c342a428342a4ddcf2f5ac25dcb6590078`; `server_test.go`
  `7d2fede115c99df2791bba3e573a65f93ee2a9af`.

The existing read-only observation now runs before runtime EX. A positive result
only admits an attempt at the original protected path, which repeats candidate
checks and observation. Final runtime/team ownership, fresh profile, authority,
manifest, route, native and policy checks, native reconciliation and completion
callback remain protected. The same context, ten-second attempt budget and
two-second retry cadence remain. No cached observation, receipt, timer, schema,
dependency, helper, service or frontend change is part of A0.

## Checks and actual results

From the DW worktree, `nix develop --command gofmt -w
portal/internal/web/server.go portal/internal/web/server_test.go` completed
successfully. `git diff --check` passed.

From DW `portal/`:

```sh
nix develop .. --command go test -mod=readonly ./internal/web \
  -run 'TestCurrentLeadInstruction|Test(ReconcilesDeveloperInstructionsForActiveManifestThreads|RetriesDeveloperInstructionReconciliation)' \
  -count=1
```

The first run failed because the new test statted the disposable runtime lock
before it existed. The fixture now creates and closes an ordinary runtime lock
before launching reconciliation. The same focused command then passed, exit 0,
with Go package duration 3.916 seconds. Owned sessions are joined: 25462 failed,
5313 formatting passed, 96107 focused checks passed. No source test process or
uncertain tool effect remains.

Coverage uses the real reconciliation entry and existing disposable authority and
observer/native seams:

- A blocked unavailable/cancelled observation allows an independent runtime EX
  writer on the same existing lock inode, then returns without native effect or
  completion.
- Success repeats observation under runtime EX, retains runtime/team ownership
  through native reconciliation and completion, and releases both afterward.
- Profile inode, readiness, route or cancellation changes while a writer delays
  final admission cannot use the earlier observation to authorize an effect.
- Existing binding 3/4 authority schema, revision and incarnation rejection,
  startup reconciliation and retry cases remain in the focused selector.

The index was empty at the readiness boundary. Concurrent D changes in
`portal/internal/web/static/app.js`, `static/codex-providers.js` and
`templates/session.html` were observed and left untouched. Focused selectors do
not exercise those frontend changes. No full/native suite, build, VM, CI, probe,
reload, restart, rebind, deployment or provider operation was launched for A0.

## Review and next dependency

Only the two owned files were staged and committed. The pre-stage and staged
binary patches were byte-for-byte identical; their SHA-256 is
`9f1b77aa9cd05500cdeaff1e52473a502c92803bcd32843d226e7621bd9a98d7`.
The committed parent, tree, two-path inventory and patch hash were verified against
that staged proof before publication. Owned paths are clean and the index is
empty. All D frontend, browser-test and documentation changes remain unstaged.

Ordinary `nix develop --command git commit -F <private-temporary-file>` succeeded.
No hook framework is declared and the configured/default hook location has no
active hooks; no hook bypass occurred. Nix fetched missing shell inputs and built
the shell environment. Nix/compile waiting was not separately timed; 3.916 seconds
is the Go package duration, not total working time. The commit/publication handles
26584, 39266 and 1163 are joined.

SSH publication updated only canonical
`refs/heads/2026-12-02-codex-provider-fallback` from expected-old c94 to the exact
A0 head. An ancestry check established the fast-forward before the expected-old
lease push. A fresh `git ls-remote --heads origin <canonical-ref>` returned the
exact head. Local canonical `git update-ref <ref> <head> <c94>` then succeeded;
the origin tracking ref matches. Local and remote-tracking
`2026-12-03-portal-provider-recovery` remain at c94. Earlier refs are retained;
there was no duplicate remote branch, source rewrite, default write, pin update
or foreign checkout mutation.

A0's complete c94-to-head history is one commit:
`31aa36867f629327fc0abf6d17cb87f9d78a8973`,
`web: preflight lead reconciliation before runtime lock`. There is no superseded
A0 approach or follow-up commit to consolidate. A0 introduces no migration or
persisted format. The existing canonical history is unchanged; from selected
public base `68a6b94a20a4f35639b66b49f11ae20ebc959a06`, its full ordered series is:

```text
dd9cccfae18912a17f94fdbf390409c2e8953651
c6447ec21a0f30e642e67db4d0b91ca2e724c18c
8c8112cd3625ed09159250b15a65629d60030027
10714100a4ac9bc9bf8c79ca7b0b31f33e4a4143
00f64bce72e0ab751f1676ced4da9d5f391187a2
1bb5e21aa9f9cd121858d7fd2acf732ca998b987
5b2a97970ca01b28e72034b2e4f355973df947d7
ed817bcb5d933c32821f573d0de5dfcc445f1b48
c94fc0d88154f8b7c2077f679e5e49ed63f97650
31aa36867f629327fc0abf6d17cb87f9d78a8973
```

Parent history, migration provenance and other packages retain their owners'
accepted evidence. Independent review of the eventual composed branch and any
subsequent runtime canary remain lead-owned. A0 does not claim integration or
deployment readiness.

Exact committed anchors: `portal/internal/web/server.go:786` is the reconciliation
entry; preflight at line 801, protected repeat at line 809 and shared helper at
line 871. Tests in `portal/internal/web/server_test.go` start at line 134
(same-inode writer/error/cancel), 195 (repeated proof/native ownership), 242
(drift/cancel) and 322 (binding/authority compatibility).

The nearby technical comments explain why preflight grants no authority and why
final observation repeats. No separate product documentation or user-facing prose
change is useful for this internal ordering correction. The design brief remains
the session rationale; no new recovery procedure is claimed.

Readiness report `5369b14a-6fd8-4fdb-bf45-8739b297d25f` was twice definitively
refused by the CLI as busy, with no delivery. Public `report_to_lead` message
`a614f422-8ccf-4543-b4e7-c9c98c5f8c5a` was refused as inactive caller. No new
operation, identity change or lock bypass was attempted. The retained-helper
command-rebind question remains separate and unresolved; no live helper action
was taken.

The next checkpoint report `1c54a85e-0b52-43e0-96c0-2a36f743753c` and early window
release report `fa55a689-a937-48e8-ac55-805dfd26f63c` were delivered through the
approved CLI fallback, steering lead turn `01a23df9-6a30-7903-9099-974cff06bbd0`.
The public report tool still refused the retained caller. No delivery retry
repeated a source command or publication.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/>.
