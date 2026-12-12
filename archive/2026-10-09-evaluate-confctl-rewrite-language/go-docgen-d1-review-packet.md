# D1 final committed-unit review

Review the completed Pandoc Markdown emitter unit under all four lanes. Overall
risk is conservatively high: generated output/literal-content contracts change
for documentation consumers. This is a committed source review before actual
backend/package checks, not full29 behavior or normal-tooling readiness.

Session: 2026-10-09-evaluate-confctl-rewrite-language, workspace
/home/aither/workspace/ai/vpsfree.cz. Full Go completion remains the objective;
plan.md and state.md retain owners, ordering, compatibility and open gates.

Repository confctl; worktree worktrees/<session>/confctl-docgen-pandoc;
branch2026-10-09-evaluate-confctl-rewrite-language-docgen-pandoc.
Genuine base/sole parent6c3a85b33e7cb744e828b033fc200d42771bd667.
Head0b0e732d79ab32786b3da746c4754a8412c35374.
Tree941300f97e5bfffb777f349d32caaf14c61825f1. Clean at parent inspection.

The sole new commit changes11 paths/414 insertions/66 deletions: two owning
emitter files, their tests, new pandoc_test.go, three new testdata/pandoc files,
owning README and narrowly affected cmd/confctl-docs entry/formatter tests.
Four paths are new. All614 unowned old entries, three historical fixtures,
shared formatter/core/SDK/registry/Process, command adapter source and M/D2/
package/flake/shell/hooks/CI source remain unchanged.

Accepted brief: [T1b backend design](go-docgen-backend-design.md),
31554B/SHA256d1049e595e62dcf6c565884cecaaaf45229f6a84c50e5b74005acd1e5ff2762f.
Read it fully. D1 is its separately reviewable dialect-emitter portion; D2
tool/bundle/flake/embedded manual context remains later. M is a separate source
unit and actual checker remediation, not part of this diff.

Required behavior: explicit JSON-string YAML metadata; level-one sections and
level-two command headings; genuine definition-list bodies with paragraphs and
relative indentation; complete fenced defaults/present examples and multiline
tag literals; safe fence lengths. Preserve actual declaration selection/order/
duplicates, example truthiness, shared Nix encoding/raw-expression bypass,
limited tag/entity ordering and file-writer access/error effects. Do not assume
authored Markdown proves its eventual parsed/rendered structure.

Complete owner packet:
/tmp/2026-10-09-evaluate-confctl-rewrite-language-docgen-pandoc-d1-v1/completion.json,
regular0644/43892B/SHA256aab6cb1e191c8982c2d78f5ed089d92a1e6db95ffbc7daebba28bef7133eb4a0.
source-manifest.json5369B/SHA25615c22c9232a2446ac25d23e24cc9889c1056700b9f09157c8194e8ee8185d0f1;
final-full.diff40206B/SHA256022cd5f5ba28f556fbf45459122021690715db2b72125d4a259e3debd26a7d4a.
Read complete packet, actual source/tests/fixtures and unchanged owners. Source
manifest binds11 files/modes/bytes/hashes/blobs; raw history/status/check/hook
streams and all failed attempts are retained. Parent inspected current identity,
commit/diff and raw final test/hook output; reviewer independently verifies.

Quick checks: declared Go1.26.5/local/offline tools/own caches, focused docgen+
cmd tests native0, package0.061s/0.019s versus outer1.169547s,28 top-level passes;
vet native0/outer3.594225s; gofmt/check/whitespace0. Initial combined suite
native1/outer12.056797s had stale command wrapper expectations, resolved only
through authorized literal fence/indentation assertions. No formatter or
command behavior change and no original/Pandoc/Nix/provider/package execution.
Normal commit -F/active Overcommit/Nixfmt and all commit-message hooks pass
without warnings. Two precommit message-authoring assertion failures lack
separate raw streams and are disclosed, not reconstructed.

The main agent completed user-facing-writing and full English Humanizer pass
after facts/tests settled. [Writing receipt](evidence/go-docgen-d1-main-writing-pass-v1.json)
and [approved README](evidence/go-docgen-d1-readme-approved-v1.md),
6816B/SHA2563a4f0b42869acc1a3c32c978beb6922f4a56dd2ed8d54011f92bbd14b538c20d,
are exact in the commit. Prose clarifies relative indentation/component roles
and keeps commands/values/links/facts. Quick results are reused only because
this last pass changed prose alone. Other tested sources/snapshots are exact.
README is the owning explanation and entry point; no public guide or normal
tool availability rewrite is useful before adoption. Historical goldens remain
historical, new expected outputs are authored source-derived fixtures.

Consumers: cmd/confctl-docs and its file adapter use this package, actual typed
registry help owns command declarations, core.DocumentationNixLiteral owns Nix
encoding. Actual Pandoc factory/docs packages are later consumers, not invoked
by this unit. Review proportionality and shared ownership; no alternate
md2man renderer, Markdown parser, Nix serializer or broad test framework is
nominated. Tests must cover each actual declaration/Help block, not global
uniqueness of flags that legitimately recur across scopes.

Assigned inherited series from bbde13f86ff6dae3f63c3b4de7ad5446a2907851:
177899d0299f02b4c3f1fcd41afd7faf6dfc6476,
dfcec00f8ecb2657abab2f53953b02a0ab0f0f49,
322273ee06ca39f3578c920b44cf322c9e83cc27,
6c3a85b33e7cb744e828b033fc200d42771bd667, then this0b0e732 unit.
Inherited formatter/docgen follow-ups still need disclosed owning-commit
consolidation at final assembly, as already noted in M review; this is no clean
whole-rewrite readiness claim. Assess history/final diff/obsolete approaches,
repeated dependency/input/pin/generated streams and migration provenance
explicitly. No migration or schema release/deployment/external-consumer boundary
is nominated, and no repeated update stream is introduced by D1.

Residual gates: actual Pandoc AST/man/HTML content, repeat renders, package
closure/installation, M checker corrections/H4, D2/context/declaration coverage
in rendered outputs, normal Ruby-free package/shell/docs/hooks/CI, all29 runtime
behavior and final consolidated branch review/publication. I2/full47 remain
unresolved in their own scope. No merge/deploy/default/lifecycle/handle79393.

Select reviewer0 by retained lowest-index rule, saved gpt-6-astra/xhigh/read_only,
thread01a12199-a802-7142-b4ea-972500f82470. Read mandatory-change-review/all four
references and applicable full workspace/local guidance; verify own current/
native/live identity. Review directly with no delegation, writes, tests/builds/
provider/network execution or active other-owner WIP. Report concrete findings
by lane/severity/commit/path/line plus residual and history/stream/migration
conclusions. Lead owns disposition.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/).
