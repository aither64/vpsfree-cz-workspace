# Review of the dev-workspace 26.11 VM driver correction

This updates only D in [review-packet-standalone.md](review-packet-standalone.md).
The reviewed R branch is unaffected. The 26.11 pin is still the exact
previously reviewed dependency. Both [jobs from attempt 1](https://github.com/aither64/dev-workspace/actions/runs/49317395783/attempts/1)
failed at a private assertion that expected a shell fragment from the old
NixOS test driver. The selected driver's input already uses a store file
written via structured attributes. That file feeds the lint, type and
execution steps. The correction removes the obsolete override, preserving
the entire fixture outside the deleted block, both test modes and all
coverage. See design.md D correction.

Worktree `worktrees/2026-12-14-nixpkgs-26-11-upgrade/dev-workspace`, target master. Complete range
from 200bc3ddca3bc5706d9cbd59d07787a10898f9e6 to
e1644152464a682dcb4d341f49e1264a6766d631, one pin and one test compatibility
commit. Full series:

- 467ad2ada3dda976720d1593e184273a7d6ccf85 nix: update the workspace nixpkgs input to 26.11
- e1644152464a682dcb4d341f49e1264a6766d631 test: use the upstream file-backed session creation driver

Only the second commit adds new review scope. No intermediate lock update,
superseded approach, versioned migration, deployment or release. The prior
published pin was never integrated. The corrected SHA supersedes it for
extension consumption. Recovery of source is a revert with matching
inputs. Installed profile recovery continues to use the established
forward-only workflow. No product documentation changes are warranted
because the fixture retains the observed contract and the same check entry
points. Runtime, host and review risk remain as in the earlier packet.

Quick checks at the corrected commit passed: whitespace and Nix parse,
CI-equivalent Pi SDK source, full no-build flake evaluation, both driver
and VM derivations, exact byte proof for unchanged fixture and Nix driver
script structured storage above the per-environment-entry limit. Python
compiled both script writers' exact rendered text (smoke 141,990 bytes,
extended 142,168 bytes). Derivation inspection confirmed Ruff and ty are
strict and read the installed file. Relevant unchanged host/module and
package separation checks retain their evaluated identities. Build and
native VM evidence remains post-review. Retained reviewer0 covers general,
architecture, scope and risk relevant to changes in the VM check boundary.

## Review disposition

Retained reviewer0 (GPT-6.2 Sol, xhigh) found no Blocking or Important
issues in the general, architecture, scope and risk lanes. The existing
published pin commit is retained with the compatibility fix as a separate
commit so the original CI result and precisely scoped change remain
auditable. The intermediate 467ad2a failed attempt 49317395783. It is not
a qualified candidate. No repeated pin streams, obsolete attempts kept as
new functionality or migrations. Consumers use only e164415 or its accepted
successor. Extended driver and VM coverage is independent of ordinary push CI.

## Third candidate at f52e2d03

Both jobs in [run 49320694832](https://github.com/aither64/dev-workspace/actions/runs/49320694832/attempts/1)
failed after passing the prior driver evaluation gate. Session creation
strict ty rejected two uses of deprecated copy_from_vm. Upstream is a
forwarding alias for copy_from_machine with the same arguments. Essential
Go checks found exactly two build-fail events for test calls to WaitGroup.Go
in a Go 1.24 module. No test-level failure. Exact final proposed head
f52e2d03b470f34c3cc0ce4e61b8c4b5b35d6fa0 adds the sole commit
“test: fix session creation and Go compatibility checks” after e1644152.
It changes only test source in nix/tests/session-creation.nix,
portal/internal/maintenance/performance_test.go and
portal/internal/teamruntime/roster_cache_test.go. Compare the complete
original base-to-new-head range and the new three-file delta. Prior
published candidates retain their verification lineage but were never
integrated, deployed, released or used as final selected consumer inputs.
No new migration, repeated pin stream or scope change.

The two Python calls now use copy_from_machine with unchanged paths and
finally behavior. Both Go tests use existing Add/go/defer Done/Wait style,
preserving worker count, loops, store capture and assertions. No change
to Go module support, application source, inputs, fixture cases, tools or
deployment. No change to product docs. Local check reproduced exact strict
ty failure on e1644152. The new head passed full flake no-build and all six
real driver derivation evaluations. Replay used the pinned prelude/hints,
typed script bytes, dependencies, ty 1.1.0 and Ruff 0.17.4 and passed all
six VM scripts. Pinned go test and go vet stdversion passed both packages
and the concurrency tests passed three focused iterations. Hosted CI must
still run both actual failed jobs at the new head. Plan bounded additional
driver and disposable VM coverage after review. Same reviewer, all lanes
for affected test compatibility.
