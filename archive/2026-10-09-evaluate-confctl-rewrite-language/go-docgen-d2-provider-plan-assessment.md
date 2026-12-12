# D2 provider and saved build-plan assessment

This is a source-only assessment of corrected D2 `c7c964473bb29e2ebf632917284e249fd2f2da1b`, not authorization to evaluate, query caches, realize packages or change a recipe. The smallest useful continuation is a finite identity check and a substituter-aware dry plan of the existing actual-declarations expression. Preserve its default/local source and CSS proof. Do not change the compiler, pin, CGO, vendor hash, declarations or renderer to make the plan smaller.

## Findings and their limits

1. **The saved expressions select the same declared nixpkgs source.** D2 imports its already resolved store path directly. M7596 and H4 import `source.inputs.nixpkgs` from their archived root flakes. All three archived locks are byte-identical and resolve root `nixpkgs.follows = [ "vpsadminos" "nixpkgs" ]`, then `nodes.vpsadminos.inputs.nixpkgs = "nixpkgs_2"`, to revision `8b8c811c7c2541c30382c5de7ed26be055569c60`, narHash `sha256-CiOTEjmwAmG2AWnaIno9YaCJJmpca2FXPhMAsnrolCg=`. The accepted store source is `/nix/store/67svmqf6wxn3bcwdvzsp9j9iy4x5nm6d-source`. There is no source evidence that using this resolved path instead of the input's path selects a different compiler or overlays.

2. **“Root flake pkgs” is not an extra configured package set in these checks.** Every saved expression constructs `pkgs = import <that nixpkgs> { system = "x86_64-linux"; };`. None passes `config`, `overlays`, a compiler override or cross-system settings. M/H4 do not consume `legacyPackages`, a vpsAdminOS package output or an explicitly overlaid root package set. The archived confctl flake uses the same import form for its packages. A lock identifies source, not every possible impure configuration input; the next paragraph matters.

3. **The imports leave normal impure defaults in force.** The selected nixpkgs `default.nix` imports `pkgs/top-level/impure.nix`. Its config default considers `NIXPKGS_CONFIG`, then `HOME/.config/nixpkgs/config.nix`, then the obsolete `HOME/.nixpkgs/config.nix`. Its overlay default considers `<nixpkgs-overlays>`, then the home overlay file/directory, with the source's conflict refusal and ordering. All compared expression evaluations use `--impure`. The saved invocation records do not bind those complete historical environment/config/overlay contents. Therefore this assessment does not claim they were empty, identical across time, or the cause of any difference. No home configuration was inspected, reset or substituted. Source defaults are not proof of an applied override.

4. **The important backend recipe/output identity actually matches.** The D2 empty-options bundle's saved derivation directly depends on `c2s7anrdylyf362ji3jc301myx82kxai-kexec-netboot.8.drv`, with output `5pyy3h2h8nsi0ik9bk972lbjlbn78smy-kexec-netboot.8`: exactly the accepted M7596/H4 man producer. A static read of that existing derivation binds Pandoc `aa1xql3i4inp4xpzn22kn1libpawqvh8-pandoc-cli-3.7.0.2.drv` and output `0bm671an2zrjji13pna7ci7n3bpl4miz-pandoc-cli-3.7.0.2`. The D2 actual plan lists that same Pandoc derivation. Its existing derivation bytes name the same output. M7596's saved successful build stderr explicitly records fetching that exact output from `https://cache.nixos.org`. This is a recipe/output identity comparison, not an inference from a directory's existence.

5. **The 2,034-row plan is offline and is not a cache-miss census.** Its complete stderr contains one header and 2,034 derivation lines, with no fetch section. It includes the Pandoc/Haskell build graph, GHC 9.10.3 and its binary/bootstrap prerequisites, C toolchain/bootstrap stages and the new documentation producers. There is no `go-*` compiler derivation in the pending list. Calling the entire list “uncached” would overstate what the offline observation establishes. It is the work that this saved offline plan reported, not proof that all those outputs require compilation under the ordinary cache-enabled workflow now.

6. **The source explains why D2 reaches the backend again.** M7596 rendered the fixture and focused manual; its saved plan allowed cache access and listed seven small renderer/check derivations plus two fetched paths, Lua and Pandoc. H4's later offline plan listed only its helper: the focused manual was already usable then. H4 installs that rendered file and does not need to execute Pandoc. D2 creates new command/options/helper HTML/index pages, so their renderers need the Pandoc executable, independently of whether a previously rendered man file is usable. The selected `pkgs.pandoc` recipe uses `haskellPackages.pandoc-cli` and `justStaticExecutables`; its build inputs include the Haskell libraries and its native inputs include GHC. If the executable output is unavailable to the offline planner, following that source build graph explains the extensive dependency list. Exact attribution of every pending row would require a graph query and is not needed to choose the next finite check.

7. **Historical success does not establish today's store/cache availability.** M's accepted four output nodes have empty references. H4's accepted 13-path output closure contains neither Pandoc nor the Go compiler. Keeping those results does not necessarily retain their build tools. These facts are consistent with a later need to obtain Pandoc again, but there is no selected observation of GC, eviction, cache failure, daemon change or the current validity database. None is asserted as the cause. No availability or substitutability conclusion is drawn from path stat.

8. **The compiler nomination remains the normal one.** In the exact selected source, `all-packages.nix` assigns `go = go_1_26` and `buildGoModule = buildGo126Module`; that builder receives `buildPackages.go_1_26`. Its recipe is Go 1.26.5. `module.nix` adds that Go to native inputs, sets `GOTOOLCHAIN=local` and defaults CGO to the compiler's value. The x86_64 Linux recipe default is 1. H4's saved instantiated derivation observes Go `rjl1mfmj87vsapwnbnyavp2jh93f27ms-go-1.26.5.drv` / output `403r87cdqmfbzz9vignz8mdycivk99ls-go-1.26.5`, CGO=1 and GOTOOLCHAIN=local. D2's source uses the supplied `pkgs.buildGoModule`, root module floor 1.23, `vendorHash=null`, and only `cmd/confctl-docs`; no override is present. Its actual instantiated tool environment was not saved in the supplied derivation JSON, which describes the empty-options final copy bundle. That narrow remaining observation is specified below; it is not grounds to choose another builder.

The D2 actual plan includes nine project-owned pending derivations: the docgen tool, reference Markdown, two reference man pages, two reference HTML pages, helper HTML, index HTML and final bundle. The focused helper man is not among its pending rows. Actual command/option source and metadata naturally give new derivation identities; different D2 output names do not themselves show provider drift.

## Evidence read and preserved

Use these short root names only within this assessment:

- **D**: `/tmp/2026-10-09-evaluate-confctl-rewrite-language-docgen-d2-instantiation-c7c9644-v1`.
- **M**: `/tmp/confctl-docgen-t1bm-render-7596-v1`.
- **H**: `/tmp/2026-10-09-evaluate-confctl-rewrite-language-kexec-h4-package-882f-v1`.
- **P**: `/nix/store/67svmqf6wxn3bcwdvzsp9j9iy4x5nm6d-source`.

The accepted boundaries are recorded in [D2 corrected-source acceptance](evidence/go-docgen-d2-review-fix-source-acceptance-v1.json), [default/local instantiation](evidence/go-docgen-d2-fix-instantiation-acceptance-v1.json), [actual declarations and offline plan](evidence/go-docgen-d2-actual-declaration-plan-disposition-v1.json), [M focused render](evidence/go-docgen-t1bm-focused-render-acceptance-v1.json), [H4 plan](evidence/go-kexec-h4-package-plan-acceptance-v1.json) and [H4 package acceptance](evidence/go-kexec-h4-package-acceptance-v1.json). Their scopes remain unchanged.

Read D's complete checks/actual-options expressions, invocation/status records and raw streams. The full plan was read and statically counted; the full option JSON was decoded for count/name/provenance checks, not executed. D's 637 manifest entries still match the supplied source copy; its archive's 622 regular members match the copy, with the other 15 entries handled by the existing manifest's symlink identities. No extraction, rewriting, normalization or application execution was performed. Files described as readonly inputs here were treated read-only; their existing modes were not changed.

| Bound input | Bytes | SHA256 |
| --- | ---: | --- |
| D/source.tar | 4,034,560 | b2d86de22d5d575be742c7368655fff8ce44320bb1629abcd981894a34939709 |
| D/source-manifest.json | 122,596 | 99d37cc81d611dd9640e2d9c8290f2510b53b68e11960a8354b371df4b2e06a2 |
| D/checks.nix | 644 | 8ae8451e794ba21eb00ce8531b5c0ec28aeb400d19cfe85fa099c8e741bda5eb |
| D/actual-options.nix | 658 | f7d3377a935b199bee1fbab9d324a5ca58fee69583f6252c422664c02837e1ed |
| D/derivation.stdout.raw | 4,050 | 9e75acd95a72212b0c0715ebb32eedb6580bc22d8c3bfc8442079bc984b0ce87 |
| D/actual-bundle-plan.stderr.raw | 142,471 | ca450458438ca74add32e8736fba65c986a57bea4f45fde9b1f07c0e3f199b66 |
| D/actual-module-options.stdout.raw | 53,628 | 9c71530c3f1dd489605ec7657badcb0d96052cd4b6be3d2f31f24ce5d96d64e2 |
| D/actual-options.stdout.raw | 5,333 | 09631032abd115d86eb678dfb8f32de7d58872b018ed5fc625f532914fb52df2 |
| M/checks.nix | 785 | dbbdc3c2aea8178e8ca54e7aaa51973eaf7ebe0eb02b39f465ee999962d480c9 |
| M/build-stderr.raw | 1,596 | 1fe0072eb87403deb4d439991cc7c52872fc9ee752d03b5ede2a9b3f40f6e083 |
| H/derivation-stdout.raw | 4,944 | db7e1d5bc4905aa55b912169cd3e7b484a5dfa6f804bdc1e40de03ff687ba2ac |
| All three source/flake.lock | 4,178 each | 17af06ae76afeba640d695a8e974d76be742e795977d026771c178c523a4eaba |
| All three source/nix/docgen.nix | 1,548 each | a1dbb89e3a8ce7d65c57cc0cf8c4a5ad05e7e1eda8658fcbb990413388816fa3 |
| All three source/nix/kexec-netboot-man.nix | 257 each | c0cb99b27af73baa74845c1096b21889e26c9b2fee9263accc914b90ff4d4424 |
| D/source/nix/docs.nix | 3,094 | a6684a6dbf2dae371cdab750b073e595ec7b6010ab2e2126df12836cbcd2e4cc |
| D/source/nix/docgen-tool.nix | 643 | 9e85848334af5f13fb7e839aa19619b1df6cc412490d60de9f8a0bfa5536c647 |
| P/pkgs/top-level/impure.nix | 1,785 | 48709bf700d36f792908ab9a871885eb6d130b3306cc32ff1dadfd002b951a83 |
| P/pkgs/top-level/impure-overlays.nix | 2,232 | 3caa67c553228b4bdc1694c02544996b8236583af5cfca02fe84c35eeebb7722 |
| P/pkgs/by-name/pa/pandoc/package.nix | 2,441 | 5f76310ec06d66d06f23f063e72017ade3f6a32bfe0a3f851642c1a6baf8b9d3 |
| P/pkgs/development/compilers/go/1.26.nix | 6,447 | 784dc3ed952c3497706ff7d4da342a64a421f99193bff250ab34ca7da80c7ed0 |

Two exact, existing derivation artifacts were additionally read as ordinary bytes, without a Nix query: the named Pandoc derivation (9,971B, SHA256 `8834aaa5bb01c7f2bb22f1e4f590624055dc43fdfb24a4f80ebaf4e2658c741d`) and the named focused man derivation (2,509B, SHA256 `c92f034ec048126d62be62307842ba39a4c2d2cace6f528aa3d1767da312bdfb`). Static attempts to read the plan-named `2fi8nsr4bs58v67cc0gfv19xvm82zlfq-confctl-docgen-dev.drv` and `4hqhcw3pwr6pifpbn8b5j52kp7xs9ipv-kexec-netboot.html.drv` returned ENOENT. No query, realization or search for replacements followed. Missing files do not distinguish dry-plan persistence, later removal or store validity, and do not erase the saved successful observations.

The selected Pandoc package already has upstream recipe-level reference removal for its Haskell executable. Reading that existing recipe is not a proposal to strip references from confctl documentation. Retain the exact declared package as-is.

## Preserve both accepted D2 proofs

The default/local empty-options expression deliberately omits `src` when importing `nix/docs.nix`. It observed:

- `cssPath = /nix/store/jyj2ncc4dqdw3c92dyy3z8azid89vml3-style.css`, path context present, SHA256 `623bce428cbd85ba7bed96d99c47f7d47f795990516b4d8e191817a0830ad2e7`.
- The original `toString` context is empty; the corrected direct interpolation imports the CSS as an actual source input. The saved final derivation's v4 `inputs.srcs` contains that CSS basename and its builder uses the store path.
- The store-safe index name is forced successfully. Empty-options bundle drv/output are `nmv4pfir4yfaml0gzmsh84x774cl7703-confctl-docs.drv` / `dilb9kss4if70a91hs35gssvzs4i0sbc-confctl-docs`.

The separate actual-options expression also omits `src`, obtains declarations from the reviewed source's `nix/module-options.nix`, and passes all 114 declarations to the real bundle. Its observed drv/output are `4dx02yhcbkx3z3v08nmjqi3hpa51p2m0-confctl-docs.drv` / `7z641js14dc4b5jyb75lg576va9d0mpn-confctl-docs`. Its Nix `toJSON` hash is `aea1f53c7207782f600489fdb4a972ef9b4c06015b68b55cd5356ed489f83ecc`; complete CLI stdout, including its final LF, has the distinct raw hash in the table. All 114 names agree between saved check output and saved declaration JSON.

These are successful instantiation/input observations, not rendered coverage, installed-file or closure acceptance. Keep both saved expressions and raw outputs exact. Do not replace the actual declaration list with a synthetic/empty fixture for the next package check. Do not switch the source to an already imported store tree merely to avoid exercising default/local CSS behavior.

The inspected local declaration JSON contains source-local declaration paths and no literal `/nix/store/` substring. That fact does not establish a general zero-reference contract. Other supported callers can supply literal package defaults or external store provenance. The renderer's existing confctl declaration display policy remains owned by docgen; do not add further scrubbing. Later actual output/requisite inspection must identify any retained source/tool/Ruby references and their origins. Preserve truthful values even when they prevent a desired closure claim.

## Proposed next operations, each requiring lead selection

No operation in this section ran during this assessment. Keep the existing managed-watcher-unavailable fallback unchanged. Main owns selection, saved literal argv/environment context, complete separate streams/status and any later minimal-output monitoring; this record neither assigns another owner nor retries a portal operation.

### Q1: one offline identity evaluation, then only the missing tool derivation view

Use the existing Nix executable from the saved invocations:

`/nix/store/z268ylzv74wf17zqjiwih9aw36wba33x-nix-2.34.8/bin/nix`.

A narrowly selected `eval --offline --impure --json --expr EXPRESSION` can instantiate only these identities. EXPRESSION is:

~~~nix
let
  pkgs = import /nix/store/67svmqf6wxn3bcwdvzsp9j9iy4x5nm6d-source {
    system = "x86_64-linux";
  };
  tool = import
    /tmp/2026-10-09-evaluate-confctl-rewrite-language-docgen-d2-instantiation-c7c9644-v1/source/nix/docgen-tool.nix
    { inherit pkgs; };
  identity = p: {
    drvPath = p.drvPath;
    output = p.outPath;
  };
in {
  pkgsPath = toString pkgs.path;
  system = pkgs.stdenv.hostPlatform.system;
  go = identity pkgs.go // { version = pkgs.go.version; };
  pandoc = identity pkgs.pandoc // { version = pkgs.pandoc.version; };
  docgen = identity tool;
}
~~~

This is a proposed query expression, not a newly saved checks file. Use the same D CWD and ordinary environment rather than silently introducing clean-HOME/config/overlay overrides. Bind relevant environment/config inputs without leaking secrets; do not retroactively treat that current binding as the missing historical record.

Expected comparisons are the selected source/system, H4's Go drv/output, M/D2's exact Pandoc drv/output, and D2 plan's `2fi8...` tool drv. Then a single `derivation show --offline <returned-tool-drv>` should save its actual builder/native inputs, source, CGO, GOTOOLCHAIN, module inputs and focused checkPhase. Use the returned exact path, not a guessed replacement if evaluation differs. This also avoids inferring the docgen tool's CGO environment from H4 alone.

If a path/input is unavailable, evaluation fails, a source/config/overlay identity unexpectedly differs, or the tool does not match the saved plan, retain the failure/delta and return it before package realization. Do not fetch a flake, clear config, disable CGO, select a different Go version or alter the clean-source filter. An observed environment-caused difference is a concrete subsequent decision, not permission for a fallback.

### Q2: smallest cache-aware plan of the unchanged actual bundle

After identity is bound, select the same saved D2 dry-plan argv with only `--offline` removed:

~~~text
/nix/store/z268ylzv74wf17zqjiwih9aw36wba33x-nix-2.34.8/bin/nix
  build --dry-run --impure --no-write-lock-file
  --file /tmp/2026-10-09-evaluate-confctl-rewrite-language-docgen-d2-instantiation-c7c9644-v1/actual-options.nix
  bundle
~~~

This explicitly selects ordinary configured-substituter metadata access, not package realization or a new cache/builder. It can persist ordinary evaluator/derivation/cache metadata; it must not be represented as a filesystem-pure observation. Keep lock/source/expressions fixed, capture native result and both streams separately, and compare exact derivation/output identities. No refresh, pin update, alternate backend or remote-builder selection is needed.

A short result consisting of the nine known project derivations (or a subset already valid) plus normal provider substitutions is the concrete candidate for bounded realization selection. Review listed fetched paths/sizes; do not infer their identities from display names alone. A dry plan proposing the large compiler/bootstrap/Haskell graph again, a new kernel, other unexpected builds, errors or changed recipe identity stops at the plan. Do not silently let a dry plan become an extensive build.

This query addresses the main uncertainty directly. There is no reason to enumerate other compilers/backends/caches or inspect host login/TTY/provider behavior.

### P1: bounded ordinary prerequisite, only if Q2 supports it

Recommend selecting the exact existing Pandoc output and its normal runtime dependencies through ordinary substitution, with source builds disabled. One concrete prospective invocation is:

~~~text
/nix/store/z268ylzv74wf17zqjiwih9aw36wba33x-nix-2.34.8/bin/nix
  build --no-link --json --max-jobs 0 --builders ""
  /nix/store/aa1xql3i4inp4xpzn22kn1libpawqvh8-pandoc-cli-3.7.0.2.drv^out
~~~

Each displayed word/value is a literal argv item; the empty builders value is one empty argument. This is a separate selected realization of the normal declared provider, not an operation performed here. It must not compile the Haskell/bootstrap graph locally or dispatch it to remote builders. A missing/unsubstitutable dependency is a retained failure, not permission to raise jobs, choose a new cache or change the package. The declared package's dependencies, content/signature checking and ordinary trust policy remain in force; no direct archive unpack or binary replacement.

If Q2 already establishes all needed provider outputs locally valid, this extra prerequisite may be unnecessary; main can omit it. If it lists a finite set beyond Pandoc, main selects that exact set from the plan before realization, rather than assuming the old two-path M fetch list remains complete.

Recheck the unchanged actual bundle's offline dry plan after any selected substitution. It should now expose only the intended documentation work, not compiler/bootstrap builds. The later reviewed-source D2 bundle build may then be selected with its normal docgen Go compile and focused checkPhase. Keep Go 1.26.5/default CGO, vendorHash=null, GOTOOLCHAIN=local, one renderer and source unchanged. This assessment does not authorize that build.

## Later acceptance and ownership

The source owners remain frozen. No new application fix is nominated by this assessment. Main selects the bounded query/plan/prerequisite; any changed source/API requires its existing implementer and normal committed affected review. A planning record has no independent-review assignment.

After separately selected realization, the existing [backend design](go-docgen-backend-design.md) still requires actual 29-leaf/per-scope declared-option and all 114 public-option content checks, roff/HTML structure, independent raw repeat renders, exact 11-file bundle layout/modes/links/CSS, and output/requisite analysis. A repeated store path alone is not an independent render. Preserve historical Markdown/Expected/normalizers and earlier failed checks. Platform and per-machine contexts remain separately bounded gates; root x86 success does not prove aarch64 or arbitrary supplied pkgs.

The D2 functions remain opt-in. This task changes no flake wiring, normal Ruby package, shell, hooks, CI or fleet state. Existing manual/public names remain. Failed queries or unaccepted package results do not replace operational packages; source/provider selection can return to the previous reviewed revision without repairing/removing unrelated store paths. No default switch, deployment, merge, registration, tracking commit or lifecycle action follows. Full Go completion remains active.

## Tracking release boundary

The sole authored path is this previously absent regular Markdown file. Creation must use no-follow exclusive open, followed by complete byte readback, mode/identity/hash and protected-control comparison. No existing file is a replacement preimage; the delta is this one insertion. Removal is not selected.

The full applicable workspace AGENTS, sessions/lifecycle/documentation/verification routes, team guidance and documentation/handoff skills were read, along with immutable confctl AGENTS, README, current docgen README, the backend design and named D2/M/H acceptance records. The exact bound tracking CWD returned the expected session slug with native0; both DEV_SESSION identity variables were absent. The live roster still identifies architect0 as ready, gpt-6-astra/xhigh/design/workspace_write with retained instructions in this session. The initial invocation from the workspace root reported no current session; the required invocation from the bound tracking directory resolved it before session-file access. No identity was invented or changed.

Existing tracking designs, state/plan/portal and nominated raw artifacts are guarded without editing them. Before the sole insertion, 232 controls/artifacts matched exactly; parent-owned state.md changed between observations while this task had made no writes. It is not restored or amended. The first metadata comparison rounded nanosecond timestamps through JavaScript numbers; comparison from the retained original raw JSON with native integers removed that false timestamp noise and exposed only the independent state.md change. The failed prewrite assertion and raw observations remain in the tool history; no application or provider action followed. The release report supplies exact whole-file bytes/mode/hash and actual guard results. Source/archive checks are static interpretation only. No tool evaluation, build, tests, Ruby/Pandoc/provider execution, cache/network query, acquisition, host/TTY/root operation, review assignment, other-owner WIP, held I2/I3, handle79393 or lifecycle operation ran.

Session portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
