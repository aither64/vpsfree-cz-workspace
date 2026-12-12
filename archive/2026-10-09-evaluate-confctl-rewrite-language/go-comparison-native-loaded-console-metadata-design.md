# Loaded console: metadata gate preparation

DESIGN ONLY under the [assignment](go-comparison-native-loaded-console-metadata-design-assignment.md). No query/tool/provider/compiler/loader/child/TTY/native/source action selected. Saved architect0 Astra/xhigh/design/workspace_write; no delegation/override. Complete accepted [provider brief](go-comparison-native-provider-and-selection-design.md), [declaration brief](go-comparison-native-declared-gems-preparation-design.md), [JSON supplement](go-comparison-native-declared-gems-route-json-supplement.md), acceptance and Q4/Q5 records were read; earlier releases remain frozen.

## Accepted inputs and exact object

Q4: five separate native0 metadata results/1424 guards; bash5.3.9, Git2.54.0, Go1.26.5 linux/amd64, eleven environment keys/final04 build info. Default CGO=1/local/offline policy unchanged; no compiler query/final04 execution. Failed reader906a10/native1 stays: GOENV=off produced empty output, accepted by [static continuation](evidence/go-comparison-native-provider-queries-selection-v1/Q4-go-env-static-continuation-v2/acceptance.json), without replay.

[Q5 observation](evidence/go-comparison-native-provider-queries-selection-v1/Q5-ruby-load-observation.json)/[full result](evidence/go-comparison-native-provider-queries-selection-v1/Q5-ruby-load-result.json): once native0/0.49196808971464634s, stdout51512B/SHA449fe1978df83120295d5b2be5c8c806fbb247268838414932bbb35a9c6a8969, empty separate stderr. Exact private HOME/C.UTF-8/Gem.use_paths: Ruby3.4.9/+PRISM/x86_64-linux,7 pins/ordered roots,15 specs/100 features; default/locale/stdin external UTF-8, internal nil. Six bootstrap names (enumerator.so, thread.rb, fiber.so, rational.so, complex.so, ruby2_keywords.rb) stay UNBOUND registry facts. No guessed files, harness-bootstrap or closure proof.

Let E be exactly:
`/nix/store/09lh3w2askmygfizh4gdmfmgm21k78ci-ruby3.4-io-console-0.9.4/lib/ruby/gems/3.4.0/gems/io-console-0.9.4/lib/io/console.so`.
Current static read confirms regular/no leaf symlink/path=realpath,0555/55104B/SHA8fdd065db9681584f14eaac30da09657a644eb6450315fafa9a4e012339b839b; dev64769/ino23600300/mtime_ns1000000000/ctime_ns1791451366684923180. These are decimal-string native integers. Its Q5-loaded spec at that output's lib/ruby/gems/3.4.0/specifications/io-console-0.9.4.gemspec is0444/1085B/SHA4c6747dc0eb58534f7fe4b34da13945af9d52ffcc2513cde35afeb1399602ad3. Hashing E did not parse or execute ELF. compiled_cfmakeraw remains UNKNOWN.

## Tool availability and smallest next declaration

Static lstat/access/readlink found readelf/objdump absent at all9 literal ambient PATH entries, equal to Q2's bound PATH (18 exact candidates retained). Chains/hashes UNBOUND; no program, package/store census, substitute tool or handwritten ELF/loader parser.

Frozen H=38f426d13ab7aa21de27e240313c450e8f9102c6/treeaa6d2c327816a19677389cd7dd9fd247c1dd2207/sole1d0458dfd64d7ba150f6805c07fa90741b2edda0 is the only source input. At H, flake.lock SHA17af06ae76afeba640d695a8e974d76be742e795977d026771c178c523a4eaba follows vpsadminos/nixpkgs to8b8c811c7c2541c30382c5de7ed26be055569c60. N=/nix/store/67svmqf6wxn3bcwdvzsp9j9iy4x5nm6d-source. N/pkgs/top-level/all-packages.nix routes binutils-unwrapped to pkgs/development/tools/misc/binutils/default.nix (declared2.46/targetPrefix); pkgs/development/ruby-modules/gem/default.nix preserves src. Recipe/version is not output availability.

Proposed L1 only. R=/tmp/2026-10-09-evaluate-confctl-rewrite-language-loaded-console-metadata-lead-v1 is absent/unallocated. Expression strictUTF8/1568B/42LF/SHA5d6efd6a504401302dc7f23dce833201de673f57b025b22971a3a5e5e18f7052, final LF:

```nix
let
  f = builtins.getFlake "git+file:///home/aither/workspace/ai/vpsfree.cz/repos/confctl.git?rev=38f426d13ab7aa21de27e240313c450e8f9102c6";
  p = import f.inputs.nixpkgs { system = "x86_64-linux"; };
  b = p.binutils-unwrapped;
  g = f.packages.x86_64-linux.confctl.deps.gems."io-console";
  h = p.bashNonInteractive;
  route = x: { drv = toString x.drvPath; output = toString x.outPath; };
  patch = x: {
    file = toString x;
    drv = if builtins.isAttrs x && x ? drvPath then toString x.drvPath else null;
  };
in {
  flakeSource = toString f.outPath;
  nixpkgsSource = toString f.inputs.nixpkgs.outPath;
  buildSystem = p.stdenv.buildPlatform.system;
  hostSystem = p.stdenv.hostPlatform.system;
  runtimeShell = toString p.runtimeShell;
  runtimeShellPackage = route p.runtimeShellPackage;
  bash = (route h) // {
    pname = toString h.pname;
    version = toString h.version;
    selectedOutput = toString h.outputName;
    declaredOutputs = map toString h.outputs;
    shellPath = toString h.shellPath;
    source = route h.src;
    patches = map patch h.patches;
    patchFlags = map toString h.patchFlags;
    configureFlags = map toString h.configureFlags;
    compileFlags = toString h.NIX_CFLAGS_COMPILE;
    postInstall = toString h.postInstall;
    postFixup = toString h.postFixup;
  };
  binutils = (route b) // {
    selectedOutput = toString b.outputName;
    declaredOutputs = map toString b.outputs;
    targetPrefix = b.targetPrefix;
  };
  console = (route g) // {
    source = route g.src;
    patches = map patch (g.patches or []);
  };
}
```

L1 argv (NIX denotes its exact first element):
["/nix/store/z268ylzv74wf17zqjiwih9aw36wba33x-nix-2.34.8/bin/nix","eval","--offline","--no-write-lock-file","--option","allow-import-from-derivation","false","--option","substitute","false","--json","--expr",EXPRESSION].

CWD=/home/aither/workspace/ai/vpsfree.cz/repos; DEVNULL. Copy COMPLETE env/absences from [Q2 selection](evidence/go-comparison-native-q2-selection-v1/selection.json),6496B/SHA11c36b53f9f62e990dffc6e4c7827b09d40bc1d36de59ae91bbeecc47190a49f; change ONLY XDG_CACHE_HOME=R/cache,TMPDIR=R/tmp. Preserve HOME/config/NIX_PATH/PATH/locale/ordinary daemon policy. Renew Nix/config/loader/daemon bindings; no credential content read/stripping or Go/hook change.

Required strict JSON: reject duplicate/missing/extra keys, invalid UTF8/trailing values/wrong types. Root exactly flakeSource,nixpkgsSource,buildSystem,hostSystem,runtimeShell,runtimeShellPackage,bash,binutils,console. First four are strings; require flakeSource=/nix/store/8nzynmnlqgs084yc85qcd3zzcf5m9685-source, nixpkgsSource=N and both systems x86_64-linux. Route exactly drv/output nonempty absolute store-root strings, drv ending .drv. binutils adds selectedOutput:string,declaredOutputs:unique nonempty string[],targetPrefix:string; selectedOutput belongs to outputs, targetPrefix must be empty for this native route. console adds source:Route,patches:Patch[] in exact order. Patch has exactly file (absolute store path string) and drv (absolute .drv string for a derivation, null for a direct source member); no toString-object/outPath-key coercion. console drv/output must equal accepted M2 lfpm1fqlsa9p94ncwdi1r8fn69jic6d1-ruby3.4-io-console-0.9.4.drv/09lh root. All newly queried drv/source/patch/tool values stay UNBOUND until accepted; no basename-derived .drv.

L1 requires a separate grant for private0700 R/cache/tmp/receipts and ordinary local immutable-source/cache/.drv/database metadata. No network/fetch/build/realize/substitute/IFD/lock change. Native0/schema supplies declarations only; missing input/attribute/option or mismatch stops, no correction/acquisition/queue.

After acceptance, separately bind returned output/bin/readelf and output/bin/objdump: complete links including directory links, regular target/mode/access/full SHA. Missing/changed/unsupported route stops; no scan/realization. Returned archive/patch inspection needs separate finite selection; no extraction now, guessed drv or recursion.

## Runtime-shell source relationship and held environment policy

The lead extended this SAME unexecuted L1 tuple for child-environment reconciliation. N/pkgs/top-level/all-packages.nix:3323-3331 defines runtimeShell from runtimeShellPackage plus shellPath; runtimeShellPackage=bashNonInteractive, which calls pkgs/shells/bash/5.nix with interactive=false. The recipe declares shellPath=/bin/bash; its postInstall also creates bin/sh. P05 uses the selected literal RuntimeShell shebang, not a guessed sh alias or pager "-c" route.

bash has exactly Route plus pname,version,selectedOutput,shellPath,compileFlags,postInstall,postFixup (strings); declaredOutputs,patchFlags,configureFlags (ordered string arrays); source:Route and patches:Patch[]. runtimeShell is a string and runtimeShellPackage is Route. Require bash.output=/nix/store/1sr8rmx4v0v994lkbzhwc1f0qr1gxxs9-bash-5.3p9, bash.shellPath=/bin/bash and runtimeShell=bash.output+bash.shellPath=accepted Q2/Q4 executable. runtimeShellPackage must match BOTH bash.drv and bash.output. Q2 exposed the executable path, NOT a drv field: the newly returned drv and exact package relationship must be accepted; no historical drv binding is invented.

Require pname=bash/version=5.3p9 and selectedOutput=out belonging to unique declaredOutputs; preserve complete declared order including any stdenv-added debug output. patchFlags=["-p0"]. Reconcile the COMPLETE configure/compile/postInstall/postFixup strings against the bound recipe and stdenv transforms, including --disable-readline/--without-bash-malloc, actual platform flags and the shell symlink. These are build declarations, not observed compiler invocation/compiled masks or shell behavior. In particular recipe env.NIX_CFLAGS_COMPILE becomes the returned top-level h.NIX_CFLAGS_COMPILE: make-derivation.nix removes env from arguments and merges checkedEnv into the derivation. Do not query a guessed h.env field.

| N member | Bytes / SHA256 |
| --- | --- |
| pkgs/shells/bash/5.nix |10191 / 08e7f17419d488ea452d9730a5d6e5fc43ccc35e3fa6681994f2f1b74069fc27|
| pkgs/shells/bash/bash-5.3-patches.nix |716 / 01baa394f075348bb6638bfc014fe3be85978b789da36bb911441f2b82b839d7|
| pkgs/shells/bash/pgrp-pipe-5.patch |610 / 82f67b5331f724ad49b0dff873b4b97f306297dd77974f4156498eca1d0fa0ed|
| pkgs/stdenv/generic/make-derivation.nix |40990 / 738a99165205c4632759649a08ccac4cb361d90331aa8594586b15086e92300d|

The source recipe's archive hash is sha256-DVzYaWX4aaJs9k9Lcb57lvkKO6iz104n6OnZ1VUPMbo=. Its declared application order is upstream001 through009 (exact fetch hashes in the bound patch list), then the local pgrp-pipe-5.patch. Require ten ordered Patch entries, nine real derivation relationships and the exact local source-member relationship/bytes. Do not infer their store names or assert archive/patch availability. This selected package excludes passthru.tests.withChecks and its four extra test patches. Recipe license is GPL-3.0-or-later; actual returned source's applicable notices remain to bind before reuse.

After L1 acceptance, separately LSTAT/readlink/hash only its exact returned archive and ten patch paths and bind each regular file, mode, full SHA and actual source/patch relationship. Any missing or changed artifact leaves source UNBOUND and stops: no fetch/realize/extraction/source-root scan/version fallback. If present, a separately nominated bounded archive-member/notice inspection must identify the actual imported-environment, PWD/OLDPWD, SHLVL initialization/exec adjustment, underscore/export-array and sh-invocation/build-conditional owners. Apply the ordered patch relationship in analysis without modifying/extracting sources; missing patched context or configured dependency stays unresolved.

Frozen38 supplies nine fixed controller pairs and separate peer/product shebang->exec boundaries; full raw enrollment Environment/order/hash must survive. The proposed validator would require exact unique fixed names/values, split at first "=", and compare allowed names as a set without changing receipts. Optional PWD=exact private root and _=exact bound helper spelling remain proposals; no SHLVL number/set, OLDPWD allowance, arbitrary extras or strict-nine-only expectation is selected. Exact source-backed allowed values/order policy needs a new full lead disposition before imp4 edits. Source rules alone are not native observations. Released child design stays frozen, imp4 source HOLD; neither its WIP nor a future binary is an input here.

## Proposed ELF commands, one selection each

RE/OD denote separately bound absolute readelf/objdump executables; E expands exactly above. Argv are DATA. No shell/pipe/filter/demangling/normalization/debug fetch or execution of E.

L2: [RE,"--wide","--file-header","--program-headers","--section-headers","--dynamic","--dyn-syms","--relocs","--version-info","--notes",E].

L3 only if L2/source reconciliation warrants call inspection: [OD,"--wide","--disassemble","--reloc","--dynamic-reloc",E]. Retain complete instruction bytes/addresses/relocations; stripped/optimized code may block attribution. No guessed range/addresses, alternative-flag retry, ldd/ld.so/Ruby require/cfmakeraw/ioctl/private probe.

For L2/L3, CWD=R; complete env: HOME=R,XDG_CONFIG_HOME=R,LANG=C,LC_ALL=C,PATH=accepted binutils output/bin. ALL other vars absent, including loader/debug-fetch/Ruby/gem/bundler/Nix/Go/CC/native activation. This tool env changes no provider/Go/Q5 policy. DEVNULL; whole separate stdout/stderr. Tools execute their own separately bound loader/libraries; E is data. Unknown tool-loader configuration blocks selection.

L2 must retain ELF class/data/type/machine/OSABI/flags, program/section headers, all dynamic NEEDED/RPATH/RUNPATH/flags, symbols/binding/type/visibility/section/version, relocation offsets/types/symbol/addends, version needs/definitions/build-id and absences. Compare with Q5's x86_64-linux without assuming ELF64/endian/ABI. Locate cfmakeraw/tcgetattr/tcsetattr/ioctl/Ruby imports and aliases. Nonzero/warning/unsupported/ambiguous/truncated evidence stops interpretation; native status and schema acceptance differ.

Derived receipt: command/tool/E/source/config bindings, raw references/field locations, narrowly evidenced or UNKNOWN branch, loader candidates versus resolved identities, residuals. Raw receipts stay unchanged.

## Source-specific configured-mask boundary

Nominated reference source /nix/store/bynmn4awmv94frj6q2mphvmxggdpwih2-confctl-deps/lib/ruby/gems/3.4.0/gems/io-console-0.9.4 is neither a fallback provider nor proof of E's build inputs:

| Member | Bytes / SHA256 |
| --- | --- |
| ext/io/console/console.c |64952 / bfce487e9e249adcba54ee5f889b7fb526b69342014b39b47d33a804456985df|
| ext/io/console/extconf.rb |2957 / 10602e7c5a0698e26e4a80879069ef73bcef24e4d6463681ff6c8c698dbbdd26|
| COPYING |2427 / 967586d538a28955ec2541910cf63c5ac345fcdea94bfb1f1705a1f6eb36bcbb|
| BSDL |1291 / 36a9a6e7347214bbba599a412617204e65bff065dcbe5c46f5cb454c80de9eb0|

console.c:256 has the only cfmakeraw call, under HAVE_CFMAKERAW, then clears ECHOE|ECHOK. The manual termios/termio branch clears its longer input/local masks and sets CS8/VMIN1/VTIME0; common option overrides follow. extconf probes cfmakeraw against selected termios/termio headers and calls create_makefile. Ruby config headers/configure_args do not bind extension definitions. N/pkgs/development/ruby-modules/gem/default.nix explicitly deletes installed Makefile/mkmf.log/gem_make.out; do not guess missing configured-header names or assert their absence from that recipe alone.

Positive UND/versioned cfmakeraw plus relocation proves an import, not the conditional. An attributable set_rawmode call plus ECHOE/ECHOK modification can support the branch only with exact E/source/patch/build-definition relation and code mapping. Absence cannot select the manual branch: stripping/inlining/static linking/LTO/aliases can obscure it. Without sufficient relation and configured -D/Makefile/compiler artifacts or attributable code, HAVE_CFMAKERAW stays UNKNOWN. Rebuilding cannot backdate proof.

If provenance needs the existing derivation, a separate optional L4 is [NIX,"derivation","show","--offline","--option","allow-import-from-derivation","false","--option","substitute","false","/nix/store/lfpm1fqlsa9p94ncwdi1r8fn69jic6d1-ruby3.4-io-console-0.9.4.drv"], with L1's exact env/CWD/DEVNULL/effect rules and a new exclusive command receipt. Read its actual JSON version/outputs/system/builder/args/env/input-source/direct-derivation edges without assuming a schema version or recursing. Require the known output; preserve raw JSON and configured flags, which still do not prove mkmf's tested definitions. No source extraction/rebuild or additional query is implied.

Branch evidence still does not identify libc mask/termios ABI/constants/resolved implementation. NEEDED/RPATH/RUNPATH/version nominate candidates, not Q5 mappings. Inspect separately accepted returned paths/provenance one object at a time. Search-order/interposition/transitive ambiguity or missing libc build/source leaves loader/ABI/mask UNBOUND. No loader emulator/closure census/version substitute. Further nonrecursive Nix metadata needs a concrete returned edge and separate selection; it is not runtime resolution.

console_getch:571 invokes ttymode/getc_call/set_rawmode per call; ttymode saves read/write modes, protects getc, restores still-matching descriptors and can replace prior status on restore failure. Its tcsetattr retries EINTR. Ruby getc/readconv/encoding and actual per-getch/TTY/errno/restoration behavior remain separate from ELF; no Go parity proof.

## Capture, effects, review and remaining gates

Each command needs lead acceptance and separate exact selection/nonce/owner/new command receipt under R. A separately reviewed command-specific recorder is needed; frozen Q4/Q5 recorder admits only its six IDs, not L1-L4. Any recorder/source addition requires its own exact source assignment and committed all-four/history review before use. Before launch bind expanded argv/env/CWD/DEVNULL, tool chains/E/source/lock/config, absent output, and existing ordinary policy. Exclusive0700 directories/0600 invocation/running/whole stdout/stderr/native status/signal/duration/output hashes. One owned direct Start/Wait and capture/waiter joins; preserve startup exception/partial/missing streams, later receipt/close/guard errors and uncertain running owner. No timeout/autokill/group signal/daemon or descendant absence claim/follow-on/retry/repair. Explicit cancellation or selected forbidden activity alone permits stopping the verified owned handle; retain status/joins. Uncertain/long work uses established unavailable-watcher/minimal-output parent fallback, without renewed research.

Current system202/wal->samezq7/directNix and3 changed guides are explicit dispositions; old equality stays false. Finite controls:87 regular inputs,7 profile descriptors,18 absent tools,21 H sources. State concurrent/excluded. Preserve all packet/JS/os7/readback/roster/wait/schema/profile/guidance/binding/GOENV/mode/variable failures and missing streams; no attribution/restoration/global equality.

One absent/no-follow-ancestor/O_EXCL0644 release, full descriptor and independent literal/count/LF/SHA/mode/identity readback. No other file/portal/state/registration/index/ref/config/profile/lifecycle write. Notices unchanged; installation later. No product/schema/migration/API/pin/toolchain/default/deployment change. Ruby operational; rollback cannot undo auth/file/input/output/child/terminal/cache effects.

Aggregate deps/confFiles wrapper remains absent. Actual endpoint observation and wider originals, EINTR/EPIPE/O03/S08/Q6/ABI/aarch64/package/notices/mixed/race/module/full29/final whole-history gates remain separate. Active imp4 child-control WIP/new source/binary, MAIN/LOG/GP-LINUX/warning/.gems/I2/I3/79393/Expected/normalizers/held writer are excluded. No mask/closure/native/readiness certificate from metadata0; public C-U before B1. Lead full read then separate exact per-command selection. Session open.
