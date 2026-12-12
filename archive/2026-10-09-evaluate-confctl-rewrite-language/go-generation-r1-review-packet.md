# Generation R1 committed-unit review packet

Final review of the completed committed local-reader deliverable, following
parent quick checks. The separate owner provenance report is still requested;
this packet does not claim complete rewrite readiness.

Initiative: `2026-10-09-evaluate-confctl-rewrite-language`.
Workspace: `/home/aither/workspace/ai/vpsfree.cz`.
Plan/state: `plan.md`, `state.md`, `go-rewrite-plan.md` in this directory.
Design: [Stage 4](stage4-design.md), R1 and its verification boundaries, plus
[the current completion brief](go-completion-design.md), R1 section.

## Source and complete unit history

Repository: confctl, canonical objects `repos/confctl.git`.
Worktree: `worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl`.
Branch: `2026-10-09-evaluate-confctl-rewrite-language`.
Base: `bbde13f86ff6dae3f63c3b4de7ad5446a2907851`.
Head: `be43bd45565d5bd74fe0c20f9c91f57cd3f7fc3c`.
Tree: `9d880df468dc40408d9802c2907b6c0987ec0b51`.

Complete base-to-head unit series: one commit, `Read local flake generations
without changing state`, nine new files and 1511 insertions. Files are
`internal/generation/{build,list,time,roots}.go`, their four tests and
`ruby_adapter_test.go`. Native complete unit diff --check passed. There are no
unit dependency/pin/generated-update streams or migrations. No release,
deployment or external state consumption is claimed for these new files.
Independently assess obsolete history, update streams and no-migration
conclusions. The inherited rewrite history remains a separate whole-product gate.

The one commit intentionally bundles the local reader, ordering/selection,
time interpretation and calculated root identity with their supporting tests.
They define one usable read-only state boundary; no writer, root mutation,
CLI registration or build/deployment behavior is included.

## Requested behavior and acceptance

Read supported flake generation records without modifying any files or roots.
Keep ordered exact nested metadata and rejected-record reasons, source directory
and equal-date order, Ruby timestamp grammar/fractional precision, relative
store-path kernel inspection and safehost slash replacement. Support missing
current fallback without writing a replacement link; verify a present current
by membership and realpath identity. Explicit valid names remain selectable with
bad current, rejected names expose their reason, and rejected records make
numeric selection ambiguous. Numeric selectors use decimal arbitrary-precision
bounds before native indexing, with source zero/positive/negative semantics.

Root identity is a calculation over the resolved configuration path, SHA256
prefix and explicitly supplied login. It must not consult or mutate host
GC-root paths or silently substitute USER/UID. Unsupported/corrupt records
remain intact; no software-pin conversion or repair is introduced. Extra
metadata is retained/read without rewriting it.

Tests must establish ordinary/rejected/error/date/current/selector behavior and
snapshot disposable trees before/after reads. Optional newly authored Ruby
writer/time adapters have private ConfDir/GCRoot roots and an explicit pinned
Ruby selection. They are separate adapter evidence, not untouched packaged CLI
observations, and are never a Go runtime dependency. Default Go checks may skip
those explicitly optional adapters; the handoff must identify which were run.
Ruby-to-Go records belong to this unit; Go-to-Ruby written-record checks belong
to the later writer unit. No host Nix/profile/GC-root/SSH operation is selected.

## Consumers and documentation

Existing Ruby consumers are `lib/confctl/generation/{build,build_list}.rb`,
`lib/confctl/gcroot.rb`, local generation lookup in `lib/confctl/cli/cluster.rb`
and generation commands. The incomplete Go `internal/core/status.go` counter
is intentionally unchanged until an exclusive integration handoff. New R2,
comparisons/build/status/retention consumers are not represented as implemented.
No public SDK, protocol or Nix output interface changes in R1.

Owning explanations are source comments/tests and existing README local-generation
format guidance plus `docs/swpins-to-flakes.md`. Assess whether the invariants are
discoverable and consistent, without adding a separate operator bundle for a
read-only private package. Persistent state retains the same explicit flakes
format, and rejected predecessor formats are preserved. Future mutation/root
recovery requires its own later deliverable.

## Verification and review selection

Parent quick checks passed at clean exact be43bd4 using declared Go/gofmt1.26.5,
GOTOOLCHAIN=local, GOPROXY=off and GOSUMDB=off with an exclusive temporary cache:
`go test ./internal/generation -count=1` (package0.080s),
`go vet ./internal/generation` and `gofmt -l internal/generation` (empty).
Exact invocations, revision and separate raw/status records are in
`/tmp/confctl-r1-parent-quick-kgme_6fy`. The Go-only batch left CONFCTL_GENERATION_RUBY unset. A separate explicitly
selected finite quick adapter run then passed:
`go test ./internal/generation -run '^TestOriginalRuby(WriterToGoReader|TimeAdapter)$' -count=1 -v`,
package1.254s, native0. It used pinned Ruby3.4.9 and exact already materialized
TZDIR tzdata2026c, with the same private cache. Raw streams and status are the
4-* records in the same evidence directory. The real original writer supplied
records to the Go reader in disposable directories. Time adapters passed for
UTC, Amsterdam, New York, Dublin, Lord Howe and Apia. These are finite adapter
observations, not untouched packaged CLI or exhaustive date compatibility.
Owner's earlier check/hook receipt handoff remains pending and is not invented.
The parent has verified the clean exact source head and complete one-commit
history; reviewer should disclose missing owner hook provenance if still absent.
No new commit or hook bypass is involved in the parent tests.

Risk classification: high because these readers will select persistent generation
state for later deployment/deletion and must retain mixed-version record and
rollback boundaries. All four lanes apply: general; architecture/repetition;
scope/proportionality; risk/compatibility. Review under
`~/.codex/skills/mandatory-change-review/SKILL.md` and all four references, plus
applicable workspace and repository guidance. Reviewer selection follows the
verified retained roster, with saved model/effort/access and no overrides.
Review directly, without nested reviewers or source edits. Report concrete
severity-ordered findings, distinct lane conclusions, unit history/update/migration
conclusions and residual compatibility/verification gates. Do not run long
checks or claim whole-product readiness.
