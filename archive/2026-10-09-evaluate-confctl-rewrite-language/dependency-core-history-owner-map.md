# Final core history: fold maintained implementations into their owners

Lead-accepted design, 2026-10-16; see the
[execution decision](dependency-core-history-lead-decision.md).
This supersedes the unchanged-b8-plus-three
ancestry plan for the NEW assembly branch. Keep the 18 operational capabilities
in their existing order and fold old commits 19–21 into the owners below. Do
not introduce the private Unicode implementation or runtime API interpreter
and later remove them. No release, supported-consumer or state boundary has
been established that requires those implementations in this new ancestry.

This is a source-backed plan, not an executed rebase or independent review.
The inspected range is `cc40679d267165aecfa569128438bb55fe910268` to
`406bdaea74a90542cbd43b3df96dc0cd6a6dc079`, tree
`3478d6d1924e3328205ba0914d0321122776c906`. The complete
[21-commit inventory](evidence/dependency-implementation-root-v1/api-complete-inventory.json)
and Git per-path/function history supply the mapping. Reviewer0's immutable406
review is complete: **Important D-F1 and D-H1 only**, with no Blocking or
Advisory findings. The [disposition](dependency-core-406-review-disposition.md)
preserves that report; D-H1 still requires the planned history consolidation.

Both selected source corrections are ordinary-amended into the unpublished
preservation reference **`57363fdf330f5c36bc7ff5840cb785ac6e7bea2c`**, tree
**`1fd180639a588d07a56019748f59ec2173f0e145`**. The
[binding](evidence/dependency-implementation-root-v1/core-remediated-reference.json)
confirms only the prompt test and prototype producer differ from406. D-F1's
five-line challenge fixture correction passed the owning composition test
0/9.412s and lead's step9 inspection. Prototype root evaluation passed
0/4.709s and rendered Bash syntax passed0/0.012s; the owner's distinct sandbox
evaluation failure1 remains a failure. No product build follows from these
checks. Use this corrected target for final tree/diff equality, retaining the
original406 review and receipts separately. Rebase execution belongs to root.

## Complete old21 to accepted final18 mapping

Numbers identify semantic checkpoints, not instructions to copy whole commits
or final shared files. Every original capability retains its other source,
tests and documentation; later rows add only their own behavior.

| Old commit | Final owner and disposition |
| --- | --- |
| 1 `24f4a071` compatibility capture | 1: unchanged original behavior/fixtures and separate `tests/compat` module. Do not rewrite historical Ruby observations as generated-v7 behavior. |
| 2 `d8e8d6e9` root CLI/SDK/configuration | 2: root module begins at Go1.26.0, with the README minimum paragraph. No external root requirements yet. Keep initial CLI/configuration/extension APIs and the then-stdlib prototype producer. |
| 3 `4ce78eb3` input workflows | 3: final `commitStdoutTTY`, borrowed-FD helper, term/sys versions and licenses; real ordinary vendor binding and dependency notices in the prototype package. Keep inputs, job control, ordered-lock attribution and tests together. |
| 4 `93bd6225` captured commands/readers | 4: final SSH detection/size/typed termios and relevant tests; add the shared native termios helper. Retain this checkpoint's original SSH process shape, generation readers and tests. |
| 5 `81b067fd` private comparison/paging | 5: introduce final ANSI wrapping, surviving pager notice, typed Basic size/poll/masks and owning tests directly. Add ANSI's final graph/licenses. Never introduce the removed Unicode tables/source fixtures. Preserve pager-process extraction and its tests here. |
| 6 `50e02939` gen-data/provider/prompts | 6: introduce the generated-v7 provider and raw-consumed-data utilities directly, final client pin/license, typed protected prompt and matching provider/core fixtures. Include the later accepted challenge-cancel fixture remedy. Preserve file effects and private/public availability at this checkpoint. |
| 7 `10612ac0` checked errors/logs | 7: retain the complete checked-output/process/log transition. Introduce the final inert warning constructors/tests here; apply the outer AuthenticationError correction here. Do not reintroduce description warnings or discarded descriptor code. |
| 8 `7d34423f` public comparison/health/gen-data | 8: retain public dispatch/health. Introduce comparison delivery test with unix.Termios; public gen-data/TLS fixtures already use final routes/headers/challenges. Change the gen-data availability assertion here, not at6. |
| 9 `43e30136` build/status | 9: unchanged operational build/status capability, GC roots/login/cgo and owning tests/docs. Preserve its prototype CGO setting. |
| 10 `0089e34c` retention/GC | 10: unchanged removal/rotation/collection capability and partial-effect tests. |
| 11 `9c34462b` deploy | 11: unchanged deploy/health/rollback/confirmation capability and tests/docs. |
| 12 `d875f1fd` cancellable public prompts | 12: retain full public line/callback/gate transition after all callers exist. Apply only its confirmation-call changes to already-typed pager/gen-data tests; do not copy final callers backward. |
| 13 `7e66b3ea` shared document renderer | 13: unchanged Pandoc Markdown/man producer and tests. It is not a Go module consumer. |
| 14 `89053878` declaration-backed docs | 14: Go docgen, tests and README enter with ordinary vendorHash and dependency-notice installation already bound. Do not introduce null-vendor docgen and repair it at17. |
| 15 `727e23a7` four helpers | 15: helpers/modules/first helper fixture enter with final stdlib-only filters retaining go.mod/go.sum and proxyVendor=true/vendorHash=null. Keep ARM fixture boot data here. |
| 16 `857c7131` trusted hooks | 16: checker/tooling/tests enter with the final stdlib filter/module-mode binding. Keep the synthetic offline-extension fixture's own proxy. Hook prose must not call the real root dependency-free. |
| 17 `f561af10` normal packages/shells/CI | 17: normal CLI package, shells, flake wiring and CI enter with final vendor/notices and actual root file proxy. Include both final CI additions (race and hash/proxy Nix formatting). This remains a substantive composition capability, not a repair tail. |
| 18 `b8a8f4bc` expanded installed acceptance | 18: retain the installed CLI/mixed-version fixture as an independent consumer of complete composition; the earlier helper-only fixture stays at15. |
| 19 `cac5b739` later ANSI replacement | No separate commit: fold source/tests/notices into5; Go minimum/README into2; consumer packaging into3/14/15/16/17; module/hash/license changes follow first consumers. |
| 20 `e02b86fa` later terminal replacement | No separate commit: distribute functions/tests/docs across3/4/5/6/8/12, as below. Term/sys enter once at3. |
| 21 `406bdaea` later generated provider | No separate commit: provider, private fixtures/client graph into6; checked-warning integration into7; public fixtures into8; CI into17. Apply the accepted narrow fixture/package corrections to their owning earlier capabilities, not as final fixups. |

## Shared files and exact semantic preimages

Imp0 owns terminal/layout adaptation; imp3 owns generated provider and existing
core callback/fixture transitions; imp4 owns module/Nix/license composition.
Root owns ordinary stage/commit/rebase operations and final product prose.
Owners adapt only their assigned checkpoint patches against that checkpoint's
actual predecessor. Frozen author WIP is a source of immutable blobs, never an
editing workspace for this rebase. No new worktree or replay framework is needed.

- **3, borrowed descriptor:** final `process_inherited_linux.go` calls
  `basicBorrowedFD`, historically first defined at5. Introduce that exact real
  function at3 in its eventual `internal/core/pager_basic_linux.go` path, with
  only its required imports/package declaration. It uses `SyscallConn.Control`
  and has no pager/UI dependency. Introduce `term.IsTerminal` and KeepAlive in
  `commitStdoutTTY`; keep Git process/job-control logic unchanged. This is a
  reached implementation fragment, not a stub or a future whole pager file.
- **4, SSH:** add final `basicNativeTermios` to that same file; it depends only
  on the already-present FD helper, `os`, `runtime` and `unix`. Apply typed
  `sshTermios`/saved state in `process_ssh_inherited_linux.go` and its test;
  apply final `sshTerminalSize`/`sshIsTTY` in `ssh_live_linux.go`. The later5
  `runInheritedChild` extraction, startup acknowledgment and raw-result tests
  remain at5. Do not copy final `process_ssh_inherited_linux{,_test}.go` at4.
- **5, Basic:** expand the partial pager file to the full typed implementation,
  reusing the two functions already present. This owns unix.Termios, Ppoll,
  POLLNVAL/EBADF and size-order conversion. Preserve inputWait, per-mode masks,
  shared buffer, wake/join, restoration and SystemPager process ownership.
  Final `pager_wrap.go`, `pager_wrap_test.go`, `pager_basic_test.go` and
  `pager_source.NOTICE` belong here. Omit `pager_unicode_tables{,_test}.go` and
  all three removed `testdata/pager-source/` files entirely. In
  `pager_basic_linux_test.go`, carry final typed/layout/native-size/native-poll
  additions but retain pre12 `testConnectionConfirm(input, out)` calls.
  The combined native-size test first has all its Basic/SSH/Git consumers at5.
- **6/7, generated provider:** use final `auth`, `description`, `vpsadmin`
  implementation/tests and `bindings_test.go` at6, with two explicit7 boundaries:
  leave the earlier AuthenticationError wrapping rule until7 and introduce
  `warnError` plus `warning{,_test}.go` with the checked-sink transition at7.
  `description.go` now contains raw JSON/number/null helpers; it is not a runtime
  descriptor interpreter. Do not replay old7 description-warning hunks onto it.
  Existing `bindings.go`, `files*`, `generate*` and projection/file semantics
  are preserved. No provisional client or schema is used at6.
- **6/8/12, tests:** start `gendata_test.go` with final generated routes/raw
  projections/auth/partial effects but keep `TestGenDataCorePublicBoundary`
  unavailable until8. The typed `gendata_prompt_linux{,_test}.go` belongs at6,
  including final known-challenge fixtures and the accepted cancellation remedy;
  retain its pre12 confirmation call until12. At8, introduce final
  `gendata_cli_test.go`, `gendata_delivery_linux_test.go` and typed
  `comparison_delivery_linux_test.go`. At12, apply only the two pager and one
  gen-data test `commandInput`/context confirmation adaptations. Preserve the
  corrected prompt postimage through that change.
- **Documentation:** put the Go minimum paragraph in README at2 and normal CLI
  prose at17. Introduce `terminal.md` in fragments alongside reached borrowed
  FD/Git3, SSH4, Basic5, protected-input6 and serialized public-confirmation12
  semantics, ending at its exact final bytes. UI wrapping README starts at5;
  its authentication/terminal link text follows6. The generated-v7 subsection
  of `docs/compatibility/interfaces.md` belongs at6; preserve distinct checked
  errors7 and build/state9 prose rather than taking the final whole file early.
  Docgen README's vendor description belongs at14. Hook dependency prose belongs
  with hooks16; normal shell/wiring prose remains17.

`extension/` is the public SDK (`github.com/vpsfreecz/confctl/extension`). Its
five nonempty mode/blob rows are equal b8..406 in the
[corrected binding](evidence/dependency-implementation-root-v1/api-sdk-source-binding-addendum.json).
The root-module Go minimum changes at2; SDK API/source is not replaced. Preserve
its original2 introduction and6 documentation change. Never use an empty
projection of a nonexistent `sdk/` directory as evidence of equality.

## Dependency and package streams

There are three first-use dependency additions, with no version updates:

| Checkpoint | Root module graph and binding |
| --- | --- |
| 2 | Go1.26.0, no external requirements. Separate compat/fixture modules retain their own existing manifests. |
| 3 | x/term v0.47.0 plus its x/sys v0.49.0 requirement, exact sums and two licenses. x/sys may be indirect until the direct unix import at4; that classification is not a version change. Introduce the shared ordinary vendor hash with the prototype's first dependency consumer. |
| 4 | Direct unix import uses the same sys version. Resolve the actual manifest/ordinary vendor contents; do not invent a new version/hash stream for a direct/indirect annotation. |
| 5 | Add x/ansi v0.11.9 and its fixed bitset1.24.6/displaywidth0.11.0/uax29-v2.7.0/go-colorful1.4.1/go-runewidth0.0.27 graph and upstream licenses. Preserve term/sys. |
| 6 | Add only public client v0.0.0-20261016074816-30686062fc4a and approved MIT license; preserve every existing version. Root manifests can now equal the corrected final manifests. |
| 14/15/16/17 | Bind the already-selected graph to newly introduced consumers. No later version bump. Ordinary vendoring, full module proxy and filtered stdlib outputs have distinct contents/purposes. |

The first Go Nix producer is `experiments/confctl-go/package.nix` at2, with
`fixture-package.nix` importing it. Lead accepted its source-backed defect in406:
the flake still exports it while vendorHash is null for a full-root build.
**Imp4's committed correction at573** changes its vendorHash to
`(import ../../nix/go-dependency-hashes.nix { inherit (pkgs) lib; }).vendorHash`.
In its own postInstall, create
`$out/share/doc/confctl-go-prototype/dependencies` and copy the exact
`licenses/go/.` tree there. Preserve the existing flat ordered-lock/process/pager
notice destinations; add flat `gendata_prompt_linux.NOTICE` and
`gendata_prompt.NOTICE` from their two existing source paths. Those retained
prompt attributions are needed by its compiled core, too. No notice bytes or
upstream license terms change. Lead accepted this direct-brief destination
alongside the existing flat notices; it supersedes this map's earlier extra
`notices/` segment.

Keep `{ pkgs }`, `src`, both subPackages/entrypoints, CGO setting, ldflags,
checkPhase, relay and PATH wrappers unchanged. `fixture-package.nix` needs no
edit: its supplied Git/SSH/Nix/glibc tool substitutions and appended registry
postInstall inherit the fixed producer. Do not string-edit another producer's
postInstall, remove the advertised output or introduce a package abstraction.

During consolidation, the prototype dependency hash/copy begins at3, ANSI
licenses and pager notice installation at5, client license/two prompt notices
at6, and existing checked-process notice at7. Its runtime-shell binding stays
with public comparison8 and CGO with build9. This keeps compiled content and
notices together without a temporary binding that is later reverted.

`nix/go-dependency-hashes.nix` begins with the ordinary vendor member when first
consumed at3. Hash changes at5/6 reflect added dependency capabilities, not trial
pin upgrades. No unused future proxy member/producer is needed then. At13,
`nix/docgen.nix` is Pandoc-only. At14, introduce `nix/docgen-tool.nix` directly
with its final ordinary vendor lookup and license postInstall; `nix/docs.nix`
already consumes it, so17 is too late. At15 all four helper producers include
go.sum and final `proxyVendor = true; vendorHash = null` because their filtered
imports remain stdlib. Apply the same binding at16 to `nix/hook-checker.nix`.
The16 synthetic extension proxy in `tests/hooks/dependencies.nix` retains its
own fixed input/hash and is not the production root proxy.

The actual root `goModules` descriptor is first assembled in flake.nix at17.
That checkpoint owns `nix/go-module-proxy.nix` and the `proxyHash` member with
the final normal `nix/package.nix`; the proxy imports that Go package, which
does not exist before17 (the earlier path is the Ruby producer). Therefore do
not copy the final proxy earlier or publish a null root-proxy descriptor first.
The final flake root descriptor, hook docs and package are coherent at17.

Reuse a recorded hash only after binding its actual inputs/contents. Terminal
checkpoint e02 recorded ordinary
`sha256-gA2O3kR1IGarGuWs0C+pfmx5crmDYBwAJoEfPLTP4Vk=`; its graph is a candidate
for5, not proof for a different source snapshot. Final406 recorded ordinary
`sha256-bLUJQ+zwgRlQMqo9e9yaNA0cPiGhtt+dYvJuQu/9UQo=` and proxy
`sha256-pu1TW4lB9g4mcp8JJQESyfQ727M/42yYuwh5YH2xuso=`. Imp4/root verify
reusability at6/14/17; the new term-only graph at3 has no established hash here.
Keep intentional discovery mismatches in evidence, never committed fake hashes.
Root uses normal declared Nix/module preparation and ordinary hooks; no operator
cache fallback or dependency materialization inside hooks is introduced.

## Execution, verification and review boundary

With the completed immutable review and corrected573 reference bound above,
root will perform one ordinary interactive rebase from
cc40679 in existing `confctl-dependencies-assembly`. Edit the18 original owners;
drop19–21 only after their complete source/test/doc/packaging content has been
accounted for. Retained implementers make the finite adaptations above at root's
edit stops. Do not use a generic replay engine, future whole-file projections,
stubs, temporary API shims or another split-only worktree. Ambiguous conflicts
return to the owning implementer with the exact predecessor and donor hunk.

Checkpoint quicks are prospective, not reported passes: compile all current
root packages/tests with `go test ./... -run '^$'`, focused owning tests, vet,
format/Nix parse and ordinary hooks in declared environments. At3/4 check input
and scripted SSH/error paths; at5 UI/layout and scripted Basic/inputWait; at6
finite generated auth/expiry/raw projection/file effects and the corrected
`TestGenDataLinuxPromptComposition`; at7 checked-error/log tests; at8 public
registry/dispatch fixtures; at9–12 each existing capability's finite tests.
At14 run docgen/formatter tests; at15 compile/finite helper tests; at16 finite
checker/trust/manifest tests; at17 package/shell/CI source-shape checks; at18
fixture syntax and selection assertions. Real PTY, full race, package/installed
and other long acceptance stay held until final committed review. Native tests
must not be accidentally included in a purported scripted-only selection.

Imp4 also owns exact module/sum/license and ordinary/proxy/filtered-source input
bindings at their first consumers. Package realization checks, when root selects
them, follow the watcher policy and retain their actual results; this design
does not launch them or infer package success from compilation. The prototype
fix needs normal and fixture producer build/output notice checks after its
review disposition, with explicit confined fake tools for fixture effects.

Before final review, root compares the complete final path/mode/blob inventory
and tree with the corrected immutable target and compares the complete
cc40679-to-final diff. Every expected projection must be nonempty, especially
the five `extension/` rows. Old range-diff is explanatory; full tree/diff equality
and checkpoint receipts establish the preservation claim. Any additional final
source difference requires its owner and explicit disposition, not a silent
history fix. NO MIGRATIONS; old state/mixed-version obligations are unchanged.

Ask the same eligible independent reviewer for an actual new complete-range
history assessment under General and Architecture/repetition, with Scope and
Risk/compatibility where the changed composition/package/correction boundary
affects them. Supply this old21 mapping, actual new series, quick results,
dependency/hash streams, correction dispositions and exact final source binding.
Reuse unchanged final-source analysis only after that binding; do not treat an
original406 source report, prior b8 review, or empty SDK inventory as approval
of the rewritten history.
The rewritten history and changed intermediate package/source composition require
assessment; no confirmation-only rerun is requested for the narrow prompt fix.

The published b8/375 pair, old719/0c (including its three dirty preparation paths),
original authored WIP and their refs/worktrees remain untouched and available for
rollback/testing. Their availability does not require them in new ancestry.
No default merge, publication, deployment, lifecycle or production operation is
selected by this plan. Accepted two-commit configuration consolidation and final
core/SDK adoption ordering remain unchanged.
