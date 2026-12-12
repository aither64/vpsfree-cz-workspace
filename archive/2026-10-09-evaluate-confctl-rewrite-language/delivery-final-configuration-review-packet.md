# Final configuration adoption: complete committed-branch review

Review the complete configuration deliverable, all four mandatory lanes, High
risk. This is the final configuration source/history review before longer
package, shell, hook and installed checks. No prior acceptance is implied.

## Exact scope and ownership

Session: `2026-10-09-evaluate-confctl-rewrite-language`.
Plan/state: `plan.md`, `state.md`. Accepted design: `design.md` and
`delivery-reset-design.md`, especially **Final adoption base and caller contract**
and its adoption acceptance and T3 sections. Read current workspace procedures,
repository AGENTS, mandatory-change-review and all four references directly.

Repository: vpsfree-cz-configuration, NEW registered worktree
`worktrees/2026-10-09-evaluate-confctl-rewrite-language/vpsfree-cz-configuration-final`.
Branch: `2026-10-09-evaluate-confctl-rewrite-language-go`.
Base: `130c22480fab70ac9b0d175df875d01f2c03d696`.
Head: `85f72e86c5c9f9eebc5608b088d4b493b1d7be08`.
Tree: `8c21d3b2a28c731ddd8d5c3dee2106336ff7012e`.
Fresh origin/master fetch still equals base; no rebase was necessary.

All intended changes are committed; status is empty. Complete inventory, changed
file disk/index/commit equality and raw headers/full diff are in
`evidence/configuration-final-root-v1/{final-inventory.json,final-history.txt,final-branch.diff}`.
Full-index binary diff: 46321 bytes, SHA256
`1a990924e0df8333341af5aeda18ec2fe95401d35b8e0e86e198631d03469378`.

Complete three-commit series:

1. `bea717d23c883af70821ba36d707e9a9cb8c3afc`: configuration-owned executable
   site handlers, registry, public final SDK, separate vendor/file-proxy bindings,
   finite FD3/4/state tests and producer docs.
2. `537701dcc84105b99e27357533381a3e79940b8e`: one normal generated direct
   `confctl inputs set --commit --no-editor` pin to published core b8.
3. `85f72e86c5c9f9eebc5608b088d4b493b1d7be08`: normal package/shell/site/hook
   composition, explicit service Ruby and final owning README explanations.

The old published configuration0c branch and exactly three dirty preparations
remain separate and untouched. The new branch seeds only c480's site addition
without its old dependency revision. It never introduces the raw confctlGo pin,
prototype shell, old719 SDK or subsequent replacement of these. Three units
separate the site interface, generated input pin and actual composition. Final
SDK is introduced once; core pin is one logical update stream. No migrations,
schema conversions or migration release/deployment lineage exist in this range.
Please independently assess the entire history, repeated-update streams and
migration conclusion; do not infer them solely from this packet.

## Intended behavior and actual provider

Published core is `b8a8f4bc8c0e156f284e0009c460270cd5247ceb`, tree120640d7,
registered confctl-final. It has a completed all-four/High whole-branch review
with NO FINDINGS and exact-head native x86/ARM CI success. Provider review is in
`delivery-final-branch-review-final.md`; inspect relevant actual interfaces and
consumer use here rather than treating that report as configuration review.

Actual publicly resolved SDK:
`github.com/vpsfreecz/confctl v1.0.1-0.20261015170350-b8a8f4bc8c0e`;
Sum `h1:pJe9X9RnmfmpQsJEyAHXRKGlt1dvSzUQyYUH/fHQPgU=`;
GoModSum `h1:7DPDEtyyh6HeQ/0d+/xnIxjWXKqW5TSsdVl1I6hwGis=`.
Public lookup/download/get were actual ordinary Go operations, not guessed
versions or local replacements. `evidence/final-feature-publication-v1/public-sdk-result.json`
and `evidence/final-sdk-site-implementer4-v1/root-*` bind those observations.

The site consumes only the public extension SDK and actual protocol1.0.
Netboot and runtime handlers preserve inventory ordering, carried filtering,
confirmation and partial/unselected state behavior. The additional retained
53-line test covers actual deploy action/origin options for runtime.prepare.
The ten-file operational binding and immutable executable remain together;
private empty-binding fixture authority is not an operational flake output.
`moduleSource` and separately hashed `goModuleProxy` feed existing upstream
hookGoModules, without another checker/proxy/registry implementation.

The current caller remains stablea033e66 with Ruby3.4 overlay, actual Go1.26.8,
GCC15.3, Git2.54, Nixfmt1.5 and Lefthook2.1.5. The normal CLI and lower hook
checker remain core package outputs; shell/site/hook tools use caller pkgs.
`evidence/configuration-final-setup-v1/caller-eval.{json,stdout}` supplies actual
identities. Same Go output does not substitute the old caller graph.

Default/confctl-go are aliases. The Go shell retains the full upstream shellHook,
adds actual operational registry and physical live source root, and supplies
site package plus caller tools. Service Ruby is explicit and does not bootstrap
gems in the Go shell. Existing channels, mkConfctlOutputs, impureEval and all
checks (including alert-recipients) are preserved. Generated lock changes are
only confctl plus its exact published core transitives: nixpkgs_2,
nixpkgsUnstable and vpsadminos. Configuration caller/fleet nodes, root mappings
and every other lock node are unchanged; `pin-inspection.json` contains proof.

## Quicks, hooks, docs and evidence limits

- Actual public get/download0; offline ordinary tidy0 removed obsolete sums.
- Declared caller `go test -mod=readonly ./... -count=1`0/12.223s (site0.610s),
  vet0/3.276s, gofmt empty, source whitespace0. No Go source/manifests changed
  after those checks; later edits were computed Nix hashes, flake and prose.
- Two deliberate fakeHash dependency discoveries returned native1 with actual
  distinct hashes. Corrected dependency-only realization0/2.214s. These are
  not application/site package runtime or final bound-registry acceptance.
- Owning Nixfmt/parse/whitespace0; final staged whitespace0 and Nixfmt0.
- All three ordinary commits/native hooks0. Preserve TextWidth warnings and
  any retained Ruby/Bundler advisory streams; these are not warning-free claims.

Author handoffs:
`evidence/final-sdk-site-implementer4-v1/README.md` and
`evidence/configuration-final-composition-implementer4-v1/README.md`.
Root receipts: `evidence/configuration-final-root-v1/`.
Hashes/realization: `evidence/configuration-final-dependencies-root-v1/`.
Historical sandbox network refusal, initial evidence-expression formatting1,
initial overly broad owner-freeze assertion and root's two guessed lock-node
inspection assertions remain failures. Corrected finite evidence inspection
never edits the generated lock. Core local utility streams were not retained;
parent's duplicate re-realization0 has actual streams and a separate caveat.
Exact-head hosted CI is the independent package-execution observation.

Root applied the user-facing-writing/Humanizer English pass to README.md and
extensions/README.md. They describe supported shells, hook trust, source binding,
rebuild/re-entry and recovery. Core hook contracts have one linked authoritative
home. Session rollout state remains in tracking, not product prose.

## Compatibility, remaining acceptance and non-goals

Original published core26c1 and public SDK719 ancestry/ref remain untouched.
Old configuration0c and its rooted exact old719 source/package/registry remain
compatibility inputs. Final configuration is unpublished and not adopted into
master. Rollback selects matching prior CLI/site/source/registry, without
changing unrelated fleet channels or undoing completed state writes.
No shared linked-worktree hooks are installed or migrated by this change;
normal existing Overcommit hooks were used for project commits.

After disposition, select actual final package/operational registry/source,
normal/default+alias/service Ruby shells, inherited alert-recipients, and the
existing standalone T3 Git/file-proxy/trust/partial-staging/stale-manifest/restore
lane. Run existing installed fixture on finalcore with old719 plus ordinary
final-sdk pair and the final rebuilt pair. No extra harness/API is requested.
The selector data in the author handoff is formatted but unexecuted; later root
selection will bind immutable committed revisions.

Earlier installed app1ee/fixture421 is23pass/1expected rebuilt-pair skip; it is
not final configuration acceptance. Keep that and older failed attempts bound to
their exact versions. Successful installed gen-data TLS remains an explicitly
accepted unobserved limit with owning provider tests; no physical PXE/ARM VM,
fleet build, production activation, real-host mutation, default merge or lifecycle
closure is selected. Review is source/history only; lead owns runtime selection,
recording, final publication and disposition.

Reviewer selection: eligible retained reviewer0, Astra/xhigh/read_only,
independent of configuration authorship, lowest index. Keep saved settings;
perform all four lanes directly with no nested reviewer. Return distinct lane
conclusions, exact reviewed range, findings by severity and residual limits.
