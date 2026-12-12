# Documentation generator T1a committed-unit review

Review this completed bounded deliverable under mandatory-change-review before
longer backend/package integration. It is not the whole-product readiness review.

Initiative: `2026-10-09-evaluate-confctl-rewrite-language`; workspace
`/home/aither/workspace/ai/vpsfree.cz`; plan/state and current completion designs
are in this directory. Read T1a in `go-completion-design.md` and the shared
renderer decisions in `go-completion-next-units-design.md`.

## Source and history

Repository: confctl; canonical `repos/confctl.git`.
Worktree: `worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl-tooling`.
Branch: `2026-10-09-evaluate-confctl-rewrite-language-tooling`.
Base: `bbde13f86ff6dae3f63c3b4de7ad5446a2907851`.
Head: `dfcec00f8ecb2657abab2f53953b02a0ab0f0f49`.
Complete unit series:

- `177899d0299f02b4c3f1fcd41afd7faf6dfc6476`, shared Nix key layout.
- `dfcec00f8ecb2657abab2f53953b02a0ab0f0f49`, command/options Markdown generator.

The first commit is content-identical to G1 owner's
`b14e461b63d3953ba273c157dd46ed44ef85ea6a`, copied with --no-commit and a normal
hooked commit plus provenance. Only core/extension.go and its formatter tests
are in that dependency. Final core integration should use the formatter once,
then T1a source alone; no duplicate dependency stream is intended. No migrations
or superseded unit approaches. Assess history/update/migration conclusions
independently; the inherited full rewrite history still needs final review.

T1a authors13 new files under cmd/confctl-docs and internal/docgen, including
tests/testdata and README. Whole unit15 files,1579 insertions/6 deletions.
Parent confirmed clean index/worktree, exact two-commit series and whitespace0.

## Outcome and contracts

Generate command Markdown from the authoritative typed Registry.Help and path
traversal, without another CLI catalogue or executing extensions/Nix on that
route. Options accept an injected decoded loader; entry adapter owns literal
Nix evaluation argv or --module-options JSON file. Require explicit version/date.
Preserve public confctl/cluster filtering, grouping/sorting, literal/default/
example presence, exact numeric tokens, declaration rewrites, source tag/entity
conversion and raw literalExpression bypass.

One existing Nix serializer is shared. DocumentationNixLiteral and private G1
mode sort maps and use source per-map ordinary key layout; default NixLiteral
and SDK/RPC keep quoted keys. G1 request/list order is independent of map sorting.
Approved corrections use safe longer/padded Markdown delimiters and safe Nix
string/quoted-key escaping; source raw literalExpression remains deliberately
raw. Check primitive/control/interpolation behavior and existing consumers.

Fixed .new output renders before opening, then writes/closes/renames. It makes
no parent directory, cleanup, retry or rollback. Existing aliases/symlinks keep
ordinary write effects, including earlier destination changes if aliased; no
atomic isolation claim. The README's direct lead writing pass preserves these
facts. The new goldens are source-derived synthetic expectations, not original
Ruby captures; no historical Expected/fixture/normalizer was edited.

No backend, normal package/shell/hook/CI or site adoption change is in T1a.
Pandoc nomination/T1b integration is separate. Do not claim roff equivalence,
installed manuals, actual moduleOptions evaluation or full rewrite readiness.

## Evidence and quick checks

Worktree `.cache/t1a-handoff.json`:12860 bytes, SHA256
`bcf8643be36a8c341faa300f961d80dcfebef0512802d09e1866ed99969188f3`.
Parent rebound its bytes. Sibling `t1a-unit.diff`:64914 bytes, SHA256
`3de55536b98497332093884ee5379bb6f328d106b3a0c8871644a3954e6cf867`.
Check/commit receipts are siblings listed by the handoff.

All quick checks reported native0 using declared Go1.26.5, GOTOOLCHAIN=local,
GOPROXY/GOSUMDB off: tests for internal/docgen, cmd/confctl-docs and internal/cli;
targeted core formatter/default-interpolation tests; vet for those new owners;
empty gofmt listing and full diff whitespace0. Meaningful cases cover live
declarations/help/availability, exact numbers/literals/entities/backticks,
shared key policies, writer order/failure/alias residue and adapter argv/errors.
No actual Nix/backend/package execution occurred. Both source/dependency commits
passed normal active Overcommit hooks, with reviewed normal signing and no bypass.

Publication remains parent-owned: member fetch was refused by OpenSSH on a
systemd include's ownership/permissions before connecting. No remote ref change,
push or alternate SSH/config bypass. This is a tool-context gap, not a code pass
or justification for skipping publication after review.

## Independent review

Use all four lanes: general, architecture/repetition, scope/proportionality and
risk/compatibility. Risk high for generated Nix literal correctness, shared
consumer contracts and file-write/alias failure semantics. Read each lane
reference and applicable workspace/repository guidance. Discover relevant
formatter/SDK/G1 consumers and original ModuleOptions/NixFormat/ERB/Rake owners.
Owning explanation: internal/docgen/README.md, with source-derived test provenance
and accepted escaping/write behavior. Assess whether it matches implementation.

Reviewer0 is occupied by unrelated H1 review; choose the next eligible retained
member reviewer1 (saved Astra/xhigh/read_only), without overrides or nested agents.
Return severity-ordered findings, distinct lane/history/migration/update-stream
conclusions and residual gaps to lead; parent records/reconciles them. No source,
state/portal/hook edits, long tests/build, publication, merge/deploy/lifecycle or
handle79393 access is assigned. Exact final full-product review remains required.
