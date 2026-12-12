# T1b: Pandoc backend and manual package handoff

This supplement makes the accepted Pandoc nomination executable as two small source handoffs: a focused H4 manual prerequisite, then the corrected Go documentation bundle. It is a design brief, not an implementation, rendered-output observation or package acceptance. Only this new tracking file is authored. Existing designs, state, plan, fixtures and application files remain unchanged.

## Startable units and ownership

**T1b-M can start independently now.** One later assigned implementer owns new nix/docgen.nix, nix/kexec-netboot-man.nix and nix/modules/confctl/kexec-netboot/kexec-netboot.8.md, plus the finite backend fixture/check source below. It supplies one committed, independently reviewed manual producer to H4. It needs neither the unfinished CLI families nor moduleOptions evaluation nor the site fixture correction. There is no source implementation assignment implicit in this design.

**T1b-D follows corrected docgen 6c3a85b33e7cb744e828b033fc200d42771bd667.** Its owner corrects Markdown structure in internal/docgen, adds a dedicated Go docgen-tool package and documentation bundle, then hands off the narrowly additive flake wiring. Do not wait for full CLI readiness to implement or verify these private documentation units; do retain the actual registry's unavailable/conditional labels. Full CLI completeness is a later product acceptance gate.

| Owner / handoff | Exact source boundary |
| --- | --- |
| T1b-M implementer, assigned by lead | New nix/docgen.nix; new nix/kexec-netboot-man.nix; new kexec-netboot.8.md beside the old .adoc; new tests/docgen feature/check files. One renderer factory, no copy in H4. |
| H4 / imp4 | Owns nix/helpers/kexec-netboot.nix and nix/modules/confctl/kexec-netboot/default.nix, command/helper code and tests. Consumes the exact T1b-M commit and required manPage file. Supplies confirmed command facts through lead. Does not edit the new manual concurrently. |
| T1b-D implementer | internal/docgen/{markdown,options}.go and tests/README; new Pandoc fixtures; new nix/docgen-tool.nix and nix/docs.nix; new template/docgen/{index.md,style.css}; limited documentation build instructions. No shared formatter or core/CLI/Process change. |
| Exclusive integration owner through lead | Add the named docs package/check attributes to flake.nix only after its current owner releases that file. No default package, hook, normal shell or CI switch here. |
| imp1 | Its narrow experiments/confctl-go/package.nix getent-wrapper correction is disjoint: T1b does not touch that file or depend on its wrapper. Any later attachment of docs to that package waits for its committed handoff. |
| imp2 | Owns T1A-C1 actual-site fixture correction and shared formatter. T1b consumes corrected formatting once; no serializer, SDK or site-test copy. |
| T2 / final CLI integration owner | nix/package.nix, both normal dev-shell functions, shell.nix, hook/CI/default-tool selection and final normal README/manual entrypoints. It later composes the accepted docs output. H3/H4 guide ownership is handed off explicitly; no parallel docs/carrier.md edits. |

The lead accepted the T1b-M API during this task. H4 code can continue against that interface, but a nonexistent producer is not a packaged helper. The focused source commit, review and later render/install check are real dependencies. H4 must not omit the manual or reinstate Asciidoctor while waiting.

## Source baseline and open findings

The immutable baseline inspected here is 6c3a85b33e7cb744e828b033fc200d42771bd667. No member WIP was inspected. Relevant owners are internal/docgen/{markdown,options,files}.go, cmd/confctl-docs/main.go, internal/cli/{builtins,help,registry}.go, the two template/confctl-options.nix ERB files, Rakefile, nix/module-options.nix, flake.nix, nix/package.nix, experiments/confctl-go/package.nix, both declared dev-shell consumers, man/man8/{confctl,confctl-options.nix}.8.md, the kexec .adoc/default.nix and docs/carrier.md.

The accepted [affected formatter review](go-nix-literal-correction-review.md) resolves F1/F2/F3 at source level. C1 is an independently owned site-fixture gap, not new formatter authority. [T1A-A1](go-docgen-t1a-review.md) remains open until the actual backend's structure/content checks pass. The earlier [T1b nomination](go-completion-next-units-design.md) supplies the backend choice; its older claim that SDK scalar bytes stay unchanged is superseded by the accepted shared-literal correction and affected review. No lexical investigation is reopened.

The current lock follows root.nixpkgs through vpsadminos/nixpkgs to nixpkgs_2, revision 8b8c811c7c2541c30382c5de7ed26be055569c60, narHash sha256-CiOTEjmwAmG2AWnaIno9YaCJJmpca2FXPhMAsnrolCg=. Use its declared pkgs.pandoc for root documentation builds. H4 imports the same factory using the evaluated machine's pkgs; do not replace that with root/global pkgs. Availability and supported versions in those concrete package contexts still require ordinary package verification. No new pin, backend search, compiler or fallback is selected.

At this baseline nix/docgen.nix and a kexec Markdown source do not exist. The kexec module directly invokes pkgs.asciidoctor on the .adoc. Normal nix/package.nix is a Ruby shell wrapper and does not install the proposed documentation bundle. mkConfigDevShell exposes source/man through MANPATH. README assertions about installed manuals are therefore not evidence of the new package paths.

## T1b-M: exact required file API

The renderer factory is:

~~~nix
# nix/docgen.nix
{ pkgs }:
{
  renderMan = { name, src, date, footer, header }: /* regular-file derivation */;
  renderHTML = { name, src, date, footer, header }: /* regular-file derivation */;
}
~~~

This notation specifies the interface; the comments are not implementation. These functions only render a local Markdown file using the supplied package set. They neither build Go nor import a flake/moduleOptions nor resolve machines. The fixed repository callers choose names and metadata; this is not a public renderer/plugin framework.

Each result is a derivation whose output path itself is one regular UTF-8 text file, not a directory containing it. Use a runCommand-style builder, explicit build-only Pandoc, a private temporary directory and literal argument quoting via the Nix library's shell-argument facilities. Name the man derivation output using the page name and section, for example kexec-netboot.8. Do not attach executable scripts, source-directory store paths, runtime Pandoc wrappers or Ruby to the rendered output.

~~~nix
# nix/kexec-netboot-man.nix: the complete public input is pkgs
{ pkgs }:
let
  renderer = import ./docgen.nix { inherit pkgs; };
in
renderer.renderMan {
  name = "kexec-netboot";
  src = ./modules/confctl/kexec-netboot/kexec-netboot.8.md;
  date = "2026-10-14";
  footer = "kexec-netboot";
  header = "kexec-netboot";
}

# H4-owned module at nix/modules/confctl/kexec-netboot/default.nix
# passes this FILE to its existing agreed helper factory:
manPage = import ../../../kexec-netboot-man.nix { inherit pkgs; };
~~~

The H4 helper receives exactly { pkgs, machineFqdn, manPage }, embeds the actual absolute kexec path and machine FQDN as its own brief requires, and copies the supplied file to $out/share/man/man8/kexec-netboot.8. It must require manPage, with no default Ruby backend or omitted-manual route. Keep that installed file uncompressed at this seam; any later system-level man cache/compression is a separate consumer. The Go helper runtime must not reference the renderer or source merely to display help.

The fixed date above is the new manual's authored migration date, not an observed execution date or the old AsciiDoc date (2025-03-03). Change it only with a deliberate source edit. The full documentation bundle renders kexec HTML from the same Markdown with these same three metadata values; the rendered man file is reused, not rendered again by H4.

## One Markdown dialect and one backend

The actual incompatibility is concrete. Rake configures Redcarpet with disable_indented_code_blocks:true. internal/docgen/options.go currently reproduces a bare option-name line, a two-space description and four-space Type/Default/Example/Declared-by paragraphs. There is no colon introducing a Pandoc definition. Under the nominated reader those are not a proper term/definition structure and the four-space labels can become code blocks. Separately, codeSpan preserves source newlines inside backticks; an inline-code reader folds line breaks/space runs, so preserved Markdown bytes do not establish preserved multiline rendered Nix. The original '# name 8 date version' first line is md2man metadata, not Pandoc man metadata.

Correct these in internal/docgen, before the backend. Do not postprocess roff/HTML to restore omitted text, disable all indented-code handling, or normalize a failed comparison away.

- Replace metadata.header's md2man title line with a Pandoc YAML metadata block containing title, section "8", date, footer (Version), and header "confctl". Encode string values as properly quoted YAML-compatible JSON strings; metadata escaping is not a second Nix serializer. Keep explicit version/date validation and no clock reads. Backend arguments set the same values, tested for agreement.
- Emit manual sections as level-one Markdown headings and command sections as level two. The old level-two/three headings followed an ordinary level-one title; retaining them would make the man section hierarchy wrong. HTML shifts these headings by one level beneath its standalone document title.
- Each option is one definition-list term (safe single-line code span), then a blank line and ':   ' plus its description's first line. Indent all subsequent definition-body lines by four spaces, preserving the description's own relative indentation and paragraph breaks. Type, Default, Example and Declared by belong to that same definition, with blank lines between blocks. Empty descriptions still receive a definition body; duplicate option names remain separate ordered entries.
- Default and present Example values use fenced code blocks, including single-line values. Choose a backtick fence at least three characters and longer than any backtick run in that literal. Put the whole shared-renderer result or raw literalExpression inside it; preserve its content and indentation, with only the necessary closing-fence line separator added. This avoids inline whitespace folding. Do not trim, reserialize or evaluate that text. Null/false example omission, public filtering, group order, lexical sorting and stable equal-name order remain unchanged.
- Apply the same block rule to multiline literal/option-tag content in descriptions, splitting surrounding prose into blocks when needed. Single-line inline literals retain the corrected safe delimiters/padding. Preserve the existing tag-conversion order and one entity-decoding pass. Do not run a general HTML conversion engine, reinterpret arbitrary XML or add a second Markdown parser.
- The default/code examples remain display of Nix source, not proof that arbitrary source is evaluable or visually representable on every terminal. Keep the shared encoder's data errors and raw-expression bypass unchanged. If the actual backend loses a required fixture token, report/fix that exact presentation failure; do not widen a success claim or silently drop the input.

A representative definition has this structure (the indentation is part of the contract):

~~~~markdown
`confctl.fixture`

:   First paragraph.

    Second paragraph.

    *Type:* attribute set

    *Default:*

    ```nix
    {
      nested = [ (-1) 1.0e3 ];
    }
    ```

    *Declared by:* `<confctl/nix/modules/confctl/fixture.nix>`
~~~~

Use the already injected core.DocumentationNixLiteral. All F1/F2/F3 semantics, sorted per-map keys, precision and raw-expression boundaries stay with that owner. T1b only changes Markdown presentation bytes. Document that change honestly; it is not md2man output equality.

Preserve the old internal/docgen/testdata/commands.md, options.golden.json and module-options.json bytes. Add a new testdata/pandoc/ directory with dialect-specific expectations. Repoint current layout assertions to the new expected format and keep the old fixtures explicitly historical; preserve their behavioral tests for loader/render order, errors, examples, declaration paths and no mutation. Do not retain a second selectable md2man renderer just to keep an old golden assertion passing. Old raw-input nominations and compatibility Expected/normalizers remain untouched.

## Fixed Pandoc invocation and metadata

Use the same format string for both render functions:

~~~text
markdown+definition_lists+fenced_code_blocks+backtick_code_blocks+pipe_tables+autolink_bare_uris+strikeout+superscript+yaml_metadata_block-raw_html-raw_tex
~~~

The explicit extensions make the chosen contract reviewable. Disabling raw HTML/TeX prevents descriptions from supplying executable HTML and avoids format-specific disappearing raw blocks; code-span angle brackets stay literal. No embedded-resource option, Lua/JSON filter, remote image/include, network stylesheet, PDF route or renderer subprocess selected by document content. Keep links as links, without dereferencing them. The committed fixture includes angle-bracket prose and links so any reader difference is visible.

Required argument forms (each word/value is a separate argv item; NAME/DATE/etc. are quoted data in the builder):

~~~text
pandoc --from=FORMAT --to=man --standalone --wrap=none
  --metadata=title:NAME --metadata=section:8 --metadata=date:DATE
  --metadata=footer:FOOTER --metadata=header:HEADER
  --output=OUTPUT INPUT

pandoc --from=FORMAT --to=html5 --standalone --wrap=none
  --shift-heading-level-by=1 --no-highlight --css=style.css
  --metadata=title:NAME --metadata=pagetitle:NAME
  --metadata=section:8 --metadata=date:DATE
  --metadata=footer:FOOTER --metadata=header:HEADER
  --output=OUTPUT INPUT
~~~

FORMAT is the complete literal format string above. Use the pinned Pandoc built-in default man and html5 templates, deliberately; no guessed custom roff template and no new template-discovery step. The backend check binds actual generated .TH fields, section hierarchy and HTML title/head/body/CSS link. A concrete unsupported argument at the declared package version is a finding to reconcile in this owner, not permission to change the lock or introduce another renderer.

Set LC_ALL=C.UTF-8, TZ=UTC and SOURCE_DATE_EPOCH=1 in the build. Always pass the date; do not derive it from current time, git invocation, file mtime, $out or hostname. Set a private HOME under the builder's temporary directory. No user Pandoc data-dir/defaults file is consulted intentionally. Do not place source/$out temporary paths or executable paths in document text. Use --no-highlight for HTML so fenced code does not require a theme dependency; CSS is local reviewed source. Keep the default man writer's escaping, and test it with leading dot/apostrophe/backslash lines rather than supplying handwritten roff escapes upstream.

## H4 manual facts and the one-time content port

Port the Name, Synopsis, Description, all ten existing options, Bugs and About from the 1,588-byte .adoc. Keep the command/public option spellings and repository links. The new Markdown owns the Go helper manual; the old .adoc remains available to retained Ruby code/history until normal tooling migration, but is never a T1b fallback.

The new manual must describe the accepted H4 contract supplied by its current owner and [helper design](go-helper-netboot-design.md):

| Topic | Required content |
| --- | --- |
| Selection/discovery | Read httproot from private/production cmdline before applying the source's server override. Preserve URL derivation and machine FQDN. Default generation prefers marked current, then the source fallback; '-1' selects the second entry. Do not describe default as always newest. |
| Interaction/variant | Blank confirmation asks again; EOF fails. Unknown named variant warns and continues without that variant. Keep the source's default-variant/selection rules and ordered menus. |
| Sync/argv | The source default already supplies --no-sync to load, exec and unload; the flag does not provide a newly enabled sync-skipping mode. Document this quirk, not only exec as the old .adoc says. The complete joined append text, including its trailing space, is one literal argv value; shell expansion no longer occurs. Do not advertise a new parser option. |
| Transport | HTTP remains supported. HTTPS verifies system certificate trust and hostname. HTTP/1.1, guarded standard environment proxy selection with HTTP(S) proxies only, no redirects, helper retry or connection pool. Explicit 60-second dial/TLS and refreshed 60-second read/write inactivity, no total download/command/prompt deadline. These are intentional port choices, not measured Ruby timing equality. |
| Files/errors | Invocation-owned mode0600 temporary files are closed/unlinked on ordinary exits; untracked paths are untouched. Preserve primary errors, warn on unlink failure after successful load, and state that SIGKILL/power loss/kernel transition can leave residue. Removing a file cannot undo a loaded kernel or executed transition. |

Imp4 supplies a committed code/parser/options fact handoff through lead before manual acceptance. The T1b author applies it once; if source differs, resolve the exact difference before review. The lead performs the required main-agent user-facing writing pass. docs/carrier.md has a currently stale 'latest generation' sentence at lines145–146; its H4/H3 owner corrects that through exclusive handoff and links the new manual. T1b does not concurrently edit that guide. Do not add operational download/kexec/cleanup tests to documentation checks.

## T1b-D: minimal package composition

Add nix/docgen-tool.nix with { pkgs, src ? ../. }. Build only cmd/confctl-docs from the existing root Go module using pkgs.buildGoModule and vendorHash=null, as the dependency-free go.mod permits. Preserve the module floor and declared builder; no alternate compiler, CGO or vendor workaround. Keep focused Go checks in its source/check phase. This package is independent of experiments/confctl-go/package.nix, its getent change and the application wrapper. Do not build the normal CLI merely to render a manual.

Add nix/docs.nix with { pkgs, src ? ../., moduleOptions, version, date }. moduleOptions is the already evaluated declaration list from the owning flake, not a URI for a child to evaluate. Materialize its JSON as a declared build input using builtins.toJSON/toFile, then invoke the one docgen tool with --module-options FILE and --source-root SRC for options, and --kind commands for commands. Both get explicit version/date and output paths in the private build directory. No nested 'nix eval', machine inventory, settings load, registry executable or evaluation during command rendering. The entry adapter's existing explicit interactive evaluation path remains unchanged; this package selects its existing file-input path.

The bundle imports nix/docgen.nix and the focused kexec producer. Use one Markdown-generation derivation, separate renderMan/renderHTML derivations over its declared output files, then a small copy-only composition derivation. Do not invoke Nix to instantiate renderers from inside a builder. It renders confctl and confctl-options.nix roff, reuses the focused kexec roff file, renders three HTML pages from the corresponding Markdown, then renders a small static index with the same HTML renderer. Install by copying outputs, not by symlinking full source or tool derivations. Concrete paths:

| Output | Required installed path beneath docs output |
| --- | --- |
| CLI man | share/man/man8/confctl.8 |
| Options man | share/man/man8/confctl-options.nix.8 |
| Helper man | share/man/man8/kexec-netboot.8 |
| HTML manuals | share/doc/confctl/html/confctl.8.html; confctl-options.nix.8.html; kexec-netboot.8.html |
| Index and CSS | share/doc/confctl/html/index.html; share/doc/confctl/html/style.css |
| Generated/reference Markdown | share/doc/confctl/markdown/confctl.8.md; confctl-options.nix.8.md; kexec-netboot.8.md |

Use template/docgen/index.md for relative links to those three HTML names and the local CSS name. Link the existing extension SDK/experimental composition documentation and the configuration-owned netboot/runtime-kernels documentation through their established source references, clearly labeling site commands as configuration-owned rather than adding them to the 29 builtin leaves. Verify those references at integration; do not invent an installed site executable or discover/load an operational registry. All HTML pages share the adjacent style.css, with no external fonts/scripts/assets. A small committed CSS file may style body/code/pre/definition lists/tables; formatting must not hide content.

The new generated command reference must keep honest availability and declarative help. Preserve the useful source-derived NAME/SYNOPSIS/DESCRIPTION, flake-input and generation/rollback explanation from the old manual in small embedded Markdown context owned by internal/docgen (new command-intro.md/command-outro.md as needed). Keep command/global-option spellings in Registry.Help, not a parallel list. Do not copy the old Ruby UserScript registration example into the Go manual; link the existing executable extension contract with its current experimental status. Preserve the old manual itself as historical/normal-Ruby source until T2's coordinated documentation transition. Owning command units must reconcile any detailed old command prose missing from registry help before normal cutover; T1b coverage proves declaration inclusion, not full behavioral readiness. A stale flag must be checked against its original owner before a later documented correction, never silently added to the parser.

After exclusive flake handoff, add packages for confctl-docgen, confctl-docs and kexec-netboot-man, and focused documentation checks. Pass root pkgs, self.outPath, self.moduleOptions, explicit source metadata (version from the existing self revision/dev policy, date initially "2026-10-14"). The focused kexec package must remain evaluable/importable without forcing the docs/moduleOptions attributes. Do not add docs evaluation to unrelated default checks or helper inputs through an eager recursive attrset.

The normal package eventually copies or composes the accepted share directories and the normal shell uses that installed share/man. Those changes belong to T2/full CLI readiness, not this unit. Leave nix/package.nix, normal shell interfaces, Rake/Gem dependencies, hooks and ordinary CI in their current operational state here. Document the opt-in docs target in internal/docgen/README.md and a small README link after its owner handoff; retain normal Ruby instructions until the replacement is selected. No all-project Ruby-free claim follows from the doc bundle alone.

## Acceptance: source checks before backend/package checks

Keep observations and planned checks separate. Nothing in the lists below was executed for this design.

**Quick source checks in the declared Go environment, by the implementer:**

1. Focused go test and go vet for ./internal/docgen and ./cmd/confctl-docs, gofmt plus Nix formatting for owned files. Retain file-writer failure tests: render-before-open, no partial stdout, short write/close/rename failures, aliases, fixed .new residue and no directory creation. No edits to G1's distinct render-after-open writer.
2. Add source-derived Pandoc fixture expectations for genuine definitions, multiple paragraphs, empty descriptions, empty declaration lists, single/multiline/blank-line/trailing-newline values, backtick runs, nested lists/maps, exact numbers, negative lists, unsafe/reserved keys, angle brackets, interpolation and valid UTF-8. Shared formatter results are asserted as content, not recoded. Include omitted false/null examples and present zero/empty string/list.
3. Enumerate the actual BuiltinRegistry declarations: all 29 product leaves, plus framework help/root/groups as separate rows; unavailable leaves still appear. Check one command heading per path and each declaration's complete Help output once in its own code block. Options can correctly recur across command scopes; do not assert global string-count uniqueness for a flag.
4. Enumerate selected module declarations independently from the renderer: public confctl./cluster. inputs, ordered grouping/sorting, one term per record including equal-name duplicates, type/default/present-example/declaration contents. Also check a deliberately changed declaration changes the document without editing the generator.
5. Preserve historical goldens and test inputs byte-for-byte. New tests assert the corrected dialect and content; merely blessing generated output is not sufficient. Review the old/new layout diff and source-to-fixture derivation.
6. Statically inspect the three-file H4 dependency and package interfaces: file output, no recursive all-doc/moduleOptions dependency, no guessed import, evaluated per-machine pkgs, no absent-man fallback, no edits to imp1's wrapper or other shared owners.

Commit each coherent handoff and obtain mandatory independent affected review after these quick checks. Planning alone triggers no reviewer assignment now. The real renderer, package closure and composed H4 module are then checked at the exact reviewed heads through a fresh verification watcher; no long check starts in this design turn.

**Watcher-owned finite backend/package acceptance:**

- One new tests/docgen fixture and explicit assertions cover definition lists with nested paragraphs/lists, a pipe table, fenced multiline Nix/text, embedded backticks, null/default/empty values, literals and large exact number tokens, links/autolinks, strikeout/superscript, Unicode, and lines beginning with dot/apostrophe/backslash. Render with the exact nominated reader/args. Inspect Pandoc's parsed structure for the expected DefinitionList/CodeBlock/Table nodes as a diagnosis/structure check; final roff and HTML checks remain mandatory.
- Assert roff .TH name/section/date/footer/header, actual section/subsection structure and definition labels/body. Render through the already declared groff/man tooling and assert complete visible sentinel text, multiline order, no swallowed leading control line and no accidental roff directive. Assert HTML title/head/body, term/dd nesting, code/pre contents, table rows, escaped text, working local links and CSS reference. Do not compare roff to old md2man/Asciidoctor bytes or normalize missing content. Whitespace transformations inherent in display must be distinguished from lost literal content.
- Render the finite fixture and all three manuals twice in separate private directories using identical explicit metadata. Compare raw output bytes (and installed file manifest/modes), with no date/path/whitespace normalizer. Check changed version/date intentionally changes only expected metadata/content. An identical second Nix store path alone is not an independent second render.
- Generate from the actual registry and actual moduleOptions input of that reviewed source. Reconcile all29 leaf/per-scope option and public module-option coverage in rendered output, not just a synthetic sample. Check old manual non-command context and extension/site references. No declaration count is a claim that handlers execute correctly.
- Build/install the three-file focused H4 man producer independently before the whole bundle. Verify a regular roff output file; import with a separately supplied concrete machine pkgs; prove no full module-options evaluation dependency. Then compose H4's required file seam in a disposable derivation/module fixture, checking share/man/man8/kexec-netboot.8 and binary presence without running kexec, networking or reading host /proc.
- Check the docs bundle's exact file layout, permissions, local relative links and reusable MANPATH. Inspect actual output/requisites for Ruby, Bundler, md2man and Asciidoctor absence, and for accidental Pandoc/Go/compiler/source-path runtime retention. Build-time Pandoc is intentional; closure checks distinguish renderer build dependencies from installed outputs. Literal defaults and external declaration provenance can themselves contain store paths: preserve those source facts, inventory any resulting retained references, and return a concrete owner/content finding if they prevent the Ruby-free-output claim. Do not scrub references or rewrite declarations merely to pass a closure check. Rendering a link to a Ruby historical guide is not a Ruby runtime dependency. Unsupported per-machine package context is reported explicitly.
- Exercise both repository-supported architectures' appropriate package/evaluation gates, without claiming foreign binaries ran. No new pin/toolchain workaround follows a failure. Long checks use the assigned watcher and normal verification escalation; no public HTTP, production module deployment, helper action or held evaluator operation is needed.

## Compatibility, recovery and completion

The installed man names/section8 and helper public name remain stable. New Markdown/roff/HTML bytes intentionally differ; acceptance is preserved content and correct structure. There is no persisted machine state, database, helper JSON or fleet protocol migration in T1b. Old generations keep their old Ruby helper/manual closures; new H4 generations can use the Go helper with its matching manual independently. The one-time source port and explicit H4 behavior differences are documented, not hidden by a synthetic golden.

A failed generator/render/install leaves an unaccepted disposable build result and does not replace a production package. The existing docgen .new behavior remains literal for user-selected file output. Recovery is selection of the previous reviewed package/source revision; it does not undo H4 actions or authorize deletion of old generations/roots. Keep the normal Ruby tool operational until explicit cutover. No default deployment, merge, session closure, registration retry or handle79393 action is part of this task.

Completion of T1b-M means committed/reviewed source plus actual focused render/file/install evidence. Completion of T1b-D adds real declaration coverage, structure, deterministic rendering and package closure evidence. C1 actual-site tests, full29 product behavior, normal Ruby-free package/shell/docs/hooks/CI and final assembled history review remain separate. The next assignment can begin with T1b-M's exact paths/API above; T1b-D source can proceed on corrected docgen without waiting for the remaining command families.

Tracking identity was rechecked from the exact bound CWD: dev-session current returned the bound slug/native0; both DEV_SESSION variables were absent; live root/member IDs and saved Astra/xhigh/design/workspace_write/ready identity matched roster revision67. All 27 protected guidance/held/current-design byte guards matched before authoring. This document is the sole insertion; inverse nomination is removal of this exact new file only, subject to later explicit authorization. Parent state/plan are excluded from guards because they remain parent-mutable.

Stable session portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
