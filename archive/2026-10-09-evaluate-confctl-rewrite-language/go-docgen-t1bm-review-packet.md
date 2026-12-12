# T1b-M final committed source review

Review the completed six-file manual-renderer source unit, all four lanes under
mandatory-change-review. This is a final committed-unit review before real
Pandoc/backend/package checks. It is not whole-rewrite branch readiness or H4
runtime acceptance. Source scope is complete at the named commit; the registered
worktree is clean. Lead inspected every new file and the approved manual body,
and selected quick source checks passed. Owner completion/hook receipt paths
have also been requested; no unreceived hook result is certified here.

## Identity and outcome

- Session: 2026-10-09-evaluate-confctl-rewrite-language.
- Workspace: /home/aither/workspace/ai/vpsfree.cz.
- Tracking: plan.md, state.md and this packet in work/<session>.
- Repository: confctl; canonical bare clone repos/confctl.git.
- Worktree: worktrees/<session>/confctl-docs-backend.
- Branch: 2026-10-09-evaluate-confctl-rewrite-language-docs-backend.
- Genuine unit base: 6c3a85b33e7cb744e828b033fc200d42771bd667.
- Head: 2cda915a68c6972ba370ce1fa4d7e91bcbaee21f; sole parent is the base.
- Exact tree/blobs and all621 unchanged pre-existing entries are bound in
  [parent static inspection](evidence/go-docgen-t1bm-parent-static-binding-v1.json).

Implement one supplied-pkgs renderer factory with renderMan/renderHTML, a
focused regular-file kexec manual producer, the Markdown manual and a finite
post-review backend fixture/check source. No production CLI, Go generator,
package default, shell, pin, module, Process, registry or helper source changes.

Acceptance for this source unit is the exact required file API, literal
metadata/argv/environment, preserved approved operator facts, proportional
backend checks and no extra dependency/owner. Actual rendering, byte/content
checks, repeat renders, closure/install and per-machine package support are
subsequent checks, not already observed results.

## Complete unit and history

Exactly six added paths,466 additions:

- nix/docgen.nix (58 lines).
- nix/kexec-netboot-man.nix (11 lines).
- nix/modules/confctl/kexec-netboot/kexec-netboot.8.md (117 lines).
- tests/docgen/check.nix (75 lines).
- tests/docgen/check.py (134 lines).
- tests/docgen/fixture.md (71 lines).

[Complete plain-index binary diff](evidence/go-docgen-t1bm-complete-unit.diff):
16954B, SHA256589783c220cacc6ed67ab30432e2775e2c1eed14702d9faff315c85201d0f3e3.
The new renderer, its concrete manual consumer and finite check source form one
source capability. Existing AsciiDoc, templates, historical fixtures and Go
sources remain byte-identical. There is no alternate renderer iteration in this
unit. No migration, schema conversion or helper JSON/protocol change; no
merged/released/deployed/externally consumed migration version.

Complete inherited series from bbde13f86ff6dae3f63c3b4de7ad5446a2907851:

1. 177899d0299f02b4c3f1fcd41afd7faf6dfc6476: shared Nix key layout.
2. dfcec00f8ecb2657abab2f53953b02a0ab0f0f49: original Go docgen.
3. 322273ee06ca39f3578c920b44cf322c9e83cc27: corrected scalar/list syntax.
4. 6c3a85b33e7cb744e828b033fc200d42771bd667: corrected docgen expectations.
5. 2cda915a68c6972ba370ce1fa4d7e91bcbaee21f: this T1b-M unit.

The inherited formatter/docgen corrections were reviewed in their owning
checkpoints. Their follow-up history will be folded into final owning commits
during the still-pending assembly; this branch is not declared ready for
publication/integration by this packet. Independently assess that inventory and
any obsolete paths or repeated updates. No dependency/channel/input/pin or
generated-update stream is changed by T1b-M. No pin, default, publication,
configuration adoption or supported intermediate boundary is claimed here.

## Contract, consumers and documentation

Authoritative brief: [go-docgen-backend-design.md](go-docgen-backend-design.md),
31554B/SHA256d1049e595e62dcf6c565884cecaaaf45229f6a84c50e5b74005acd1e5ff2762f.
Read it fully. T1b-M owns only the new factory, focused producer and manual.
Its {pkgs} factory has exactly renderMan/renderHTML with name/src/date/footer/
header. The output path itself is a regular text file. Fixed section8/date,
explicit metadata and private build HOME/TZ/locale/epoch are intentional.
Use one declared Pandoc dialect, built-in templates and escaped literal argv;
no filters, remote resources, arbitrary renderer, Go/moduleOptions dependency,
runtime renderer wrapper or absent-man fallback.

Current new consumers are the focused producer and tests/docgen/check.nix.
H4's settled future API is {pkgs,machineFqdn,manPage}, using the machine's pkgs
and installing that required file as share/man/man8/kexec-netboot.8. H4 is still
uncommitted and is not reviewed by this packet. Its technical facts are in
/tmp/2026-10-09-evaluate-confctl-rewrite-language-kexec-h4-checks-v1/manual-facts-handoff-v1.md
(4225B/SHA256d8138b4e2f2dc0d4e6c7758a47584825dba9a369e3f8da806809cf9f63406759).
The frozen production snapshot/parent quick result and separate output-test
delta are linked in state.md; they establish only their stated private suite.
Inspect the relevant immutable/snapshot source as needed to check manual facts.

The lead applied the required main writing/Humanizer pass after those facts
settled. [Approved operator body](go-kexec-manual-operator-prose.md) is4247B,
SHA2565eca6e521b69955997c23d600cca142fb09eacdf7dec08b46224ff6e864aac2c.
Committed manual4359B has exactly that body after112B YAML/spacing. Original
option spellings, synopsis and issue/project links remain. Review selection,
confirmation/EOF, append/no-sync, transport/proxy/inactivity, owned temp cleanup,
error precedence and irreversible-load statements for accuracy. These are
supported port choices/source facts, not arbitrary Ruby byte or timing parity.

The normal Ruby manual/backend and normal package/shell/hooks/CI remain the
operational owners. T1b-D still corrects Go Markdown dialect, packages the
documentation bundle and checks actual all29/module declarations; T1A-A1 is
not closed by this finite fixture. Public build/default status remain unavailable.
The factory source/tests and actual operator manual explain this bounded
capability; no broad normal-tool availability README rewrite is useful yet.

## Quick evidence and remaining checks

[Parent quick source receipt](evidence/go-docgen-t1bm-parent-quick-v1.json),
5465B/SHA25677baa35aed9ed4aa0281ab49b814917d193942aaea2687c5077bca03d6377842:

- Exact committed source copies; Nixfmt1.4.0 --check, native0 (0.060s).
- Ordinary nix-instantiate --parse for all three Nix sources, native0.
- Python AST/compile succeeds without executing the backend checker.
- Approved manual body is byte-exact; all existing Git entries unchanged.
- Go source is unchanged, so no unrelated Go repetition was selected.

First parent parse invocation incorrectly resolved the nix-instantiate symlink
to nix, changing argv0 and rejecting --parse. Its native1/raw stderr is retained;
the corrected ordinary spelling passes. The formatter pass was reused. This is
a parent invocation error, not a source parser or hidden check success.

No real Pandoc, groff, fixture checker, renderer derivation, installed manual or
H4 package check has run for this review. After dispositions, select the actual
root-follows8b8c811 pkgs.pandoc check: structure/content, literal roff control
lines, HTML definitions/code/table/links, explicit metadata and independent
repeat renders. Focused file/closure checks precede required H4 consumption;
full docs bundle, mixed/helper/native/TTY/other-platform gates remain distinct.

## Review request and boundaries

Overall high risk: reusable Nix/file contract and operator guidance for a host
helper with irreversible load/exec effects. General, architecture/repetition,
scope/proportionality and risk/compatibility all apply. Reviewer0 is selected by
the lowest-index eligible retained review-purpose rule: saved gpt-6-astra/xhigh,
read_only, thread01a12199-a802-7142-b4ea-972500f82470; verify current live identity
and settings. No override or fallback is requested.

Read mandatory-change-review and all four references, applicable workspace
routes/local AGENTS and the complete committed unit. Perform review directly,
with no delegation, writes, tests/builds/provider/network or studied runtime.
Report concrete findings and residual limits, and assess the assigned history,
streams and migration inventory independently. No rubber-stamp conclusion is
provided. Preserve other member WIP and handle79393. Review does not authorize
merge/default publication, deployment, cleanup, lifecycle repair or readiness.

Session remains active:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
