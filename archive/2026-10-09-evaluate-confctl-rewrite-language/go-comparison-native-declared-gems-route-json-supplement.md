# Declared-gems JSON-route supplement

DESIGN ONLY. The [frozen brief](go-comparison-native-declared-gems-preparation-design.md),12022B/105LF/SHA eedb4d70e6a617dea40ecf5376abc30b22a2d2ffce062f8510a4b63f3b1be6c3 stays unchanged with its acceptance.

M1 native0/5.322904581204057s remains successful execution; its requested schema is NOT ACCEPTED. Eleven routes are strings; drvPath/outputName/outputs are absent. [Observation](evidence/go-comparison-native-declared-gems-metadata-selection-v1/observation.json) retains stdout6264B/SHA ed33131dd66507fa8c58a4b06d6231b1374c3fc38fe67095c2bca5a2c61e6b23, stderr18155B/SHA be4d50d8ca70ee13a7fc65a25928aefc32a3357806c8f4c45097c963e9a637e5, matched source/config/139-payload guards. NO MATCH receipt preceded raw JSON reading; file:// ingestion is not Internet evidence.

outPath-key coercion remains a hypothesis; no serializer investigation/evaluation. Distinct proposed M2 uses scalar keys; no M1 repair/backdating.

## Distinct proposed declaration

Same frozen tree/lock/owners, exact38 below. Literal900B UTF8/27LF/SHA256 9ced04ec94cf9127b6085960f354523ad0c9806cdc94be44614d7ddc5f49ddd6, including final LF; unevaluated:

```nix
let
  f = builtins.getFlake "git+file:///home/aither/workspace/ai/vpsfree.cz/repos/confctl.git?rev=38f426d13ab7aa21de27e240313c450e8f9102c6";
  c = f.packages.x86_64-linux.confctl;
  d = c.deps;
  route = x: {
    drv = toString x.drvPath;
    output = toString x.outPath;
  };
  names = [ "tty-pager" "tty-screen" "strings" "strings-ansi"
    "unicode_utils" "unicode-display_width" "io-console" ];
in {
  flakeSource = toString f.outPath;
  nixpkgsSource = toString f.inputs.nixpkgs.outPath;
  deps = (route d) // {
    selectedOutput = toString d.outputName;
    declaredOutputs = map toString d.outputs;
  };
  ruby = route c.ruby;
  gemPath = toString c.ruby.gemPath;
  gems = builtins.listToAttrs (map (name: {
    inherit name;
    value = route (builtins.getAttr name d.gems);
  }) names);
  envPaths = map toString d.envPaths;
  confFiles = route d.confFiles;
  bundler = route d.bundler;
}
```

Argv, final element literal above (not backslash-n text):
["/nix/store/z268ylzv74wf17zqjiwih9aw36wba33x-nix-2.34.8/bin/nix","eval","--offline","--no-write-lock-file","--option","allow-import-from-derivation","false","--option","substitute","false","--json","--expr",M2_EXPR].

Executable/mode/hash unchanged. CWD=/home/aither/workspace/ai/vpsfree.cz/repos; stdin DEVNULL. Copy COMPLETE environment/intentional_absences from [M1 selection](evidence/go-comparison-native-declared-gems-metadata-selection-v1/selection.json),7449B/SHA3a4467e3b5fa88a707841c91010ce17d65a851844c095a831a071e6784abb3f6, changing ONLY XDG_CACHE_HOME=R/cache and TMPDIR=R/tmp. Other environment/config/hooks/Go unchanged.

R=/tmp/2026-10-09-evaluate-confctl-rewrite-language-comparison-native-declared-gems-route-json-lead-v1 is proposed, observed absent, unallocated. Selection binds absent R/nonce/owner and expanded argv/environment/source/config/loader/daemon tuple; review M2 recorder separately. M1 receipts frozen.

## Required strict schema

Reject invalid/non-UTF8 JSON, duplicate/missing/extra keys, trailing values or wrong types. Preserve raw bytes/array order; object order irrelevant.

| Position | Exact keys/types |
| --- | --- |
| Root | flakeSource:string, nixpkgsSource:string, deps:Deps, ruby:Route, gemPath:string, gems:Gems, envPaths:string[], confFiles:Route, bundler:Route |
| Route | drv:string, output:string |
| Deps | drv:string, output:string, selectedOutput:string, declaredOutputs:string[] |
| Gems | Exactly tty-pager, tty-screen, strings, strings-ansi, unicode_utils, unicode-display_width, io-console; each Route |

drv/output: nonempty clean absolute store paths; drv ends .drv, output is store-root. Check lexically, no resolution/normalization. selectedOutput must occur in declaredOutputs: nonempty array of unique nonempty strings. Eleven drv values/selectedOutput/declaredOutputs stay UNBOUND; infer no basename.

Require flakeSource/nixpkgsSource/gemPath/envPaths equal M1 observation.actual_declarations; every route.output equals corresponding M1 string (qibr deps/Pnyd Ruby included). Seven gems/bundler outputs belong to unchanged envPaths. No M1 normalization, field filling or version inference.

Native0/schema/identity checks yield candidate metadata only. Any data mismatch/refusal/startup/native/guard/capture/cleanup failure stops; native/schema results separate. No retry or dependent path/spec/provider/show/dry-run/realization.

## Ownership and limits

Keep M1's0700 private directories/0600 whole separate streams/invocation/native status/signal/duration/hash/mode receipts, sole direct Wait/capture joins and source/config/139-payload guards. Credential descriptors/hashes only; local NO MATCH before disclosure; missing streams stay missing.

Preserve frozen metadata effects/cancellation/ownership and unavailable-watcher/parent fallback. No IFD/build/fetch/substitute/acquisition/version/load/native action or implied daemon ownership. No timeout/retry/repair; source rollback cannot undo cache/store effects.

Frozen component/aggregate/notices policy and regular-member/extension/compiled-mask/ABI/encoding/loader/endpoint/wider-original/package/native/public/full29/history gates remain. Final04 unexecuted; public C before B1; I2 BLOCKED/full47 unaccepted. WIP/.gems/I2/I3/79393/captures/normalizers excluded; no source/validator/layout change.

Retain guidance128/root9ca9ad0, literal292935 failure without target open/SHA, authorized successes and prior packet/launcher/JS/roster/wait/metadata failures/stream limits. Changed documentation/handoff skills fully reread/freshly baselined; no attribution/backdating.

One absent/O_NOFOLLOW/O_EXCL0644 writer, full descriptor and independent literal/count/LF/SHA/mode/identity readback;41 finite controls, state excluded/concurrent. Report deltas, no restoration/global claim/other write/lifecycle. Architect0 Astra/xhigh/design/workspace_write, no overrides/delegation. Lead acceptance then separate single selection; session open.
