# Declared comparison gems: preparation

DESIGN ONLY; no query/realization/build/load/native/source action. Architect0 Astra/xhigh/design/workspace_write; lead acceptance then separate exact selections. Session open.

Extends unchanged [accepted provider brief](go-comparison-native-provider-and-selection-design.md),94569B/468LF/SHA9e6d35ecf4953991dd8f25e4fb5fcbdd4a5b4c215eac102721237ebaea12e3b9, its acceptance/static bindings and [Q2 acceptance](evidence/go-comparison-native-q2-selection-v1/acceptance.json).

## Starting evidence

Canonical /home/aither/workspace/ai/vpsfree.cz/repos/confctl.git:38f426d13ab7aa21de27e240313c450e8f9102c6/treeaa6d2c327816a19677389cd7dd9fd247c1dd2207/sole1d0458dfd64d7ba150f6805c07fa90741b2edda0;688/all682 protected. Module root: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl-comparison-native. MAIN/LOG/PROCESS/GP-LINUX WIP, other-owner .gems, held I2/I3/79393 excluded.

Rstatic=/tmp/2026-10-09-evaluate-confctl-rewrite-language-comparison-native-static-preflight-implementer4-v1 retains139 payload rows/1295263B. Rq2=/tmp/2026-10-09-evaluate-confctl-rewrite-language-comparison-native-q2-lead-v1 retains ONE Q2 native0/6.428539637476206s; stdout663B/SHA c32f6db9a587fd1e09d9b893c7f2ffde5c85d16f072dad0a96886a96da746574; stderr18155B/SHA83b9373f58167127a59df937709d5bc566360d7f5dab7a1796e8613e282b5. Source/config/static guards MATCHED; local token-value NO MATCH. file:// Git ingestion is not Internet evidence; no build/download/native row.

D=/nix/store/qibrvyz7sw7p9lm5m4hxdz9h2820klla-confctl-deps is ABSENT: availability gate, not failed query. [Returned paths](evidence/go-comparison-native-q2-selection-v1/returned-paths-static.json) bind present RubyPnyd/runtimeShell1sr8/Gitj7fn and Go403/CCcng symlinks. Gitj7fn/ed4d9866... differs from historical b1wn. D.drvPath/load/ABI remain UNBOUND.

## Declaration and proposed M1

At38 nix/package.nix selects name-only bundlerEnv/default group/ruby_3_4/exact src/Gemfile.lock/gemset.nix. root.nixpkgs follows vpsadminos.nixpkgs -> nixpkgs_2 revision8b8c811c7c2541c30382c5de7ed26be055569c60; lock SHA17af06ae76afeba640d695a8e974d76be742e795977d026771c178c523a4eaba. Q2 returned N=/nix/store/67svmqf6wxn3bcwdvzsp9j9iy4x5nm6d-source and source /nix/store/8nzynmnlqgs084yc85qcd3zzcf5m9685-source.

N routes bundlerEnv -> bundler-env/default.nix -> bundled-common; pname=null returns basicEnv exposing gems/envPaths/confFiles/bundler/ruby. filterGemset selects platform/group/dependency closure; buildRubyGem constructs configured gems. tty-pager depends on strings/tty-screen; strings on strings-ansi/unicode-display_width/unicode_utils; harness requires io-console. Ruby bootstrap/default gems and ELF loaders remain separate.

copyGemFiles=false uses buildEnv /lib links then Ruby gen-bin-stubs; confFiles/stub derivations may also be required. buildEnv runs Perl/postBuild. Ruby loads rbconfig/rubygems/specification/fileutils to write stubs; their Bundler.setup text is not executed then. Realization is executable build work even with gems present.

NIX=/nix/store/z268ylzv74wf17zqjiwih9aw36wba33x-nix-2.34.8/bin/nix,0555/4032400B/SHA d12a0b4cdcc6d10b86a20bce737330eea5db12700f0ef8695a5965f7152faab9.
M1 argv (data only):
[NIX,"eval","--offline","--no-write-lock-file","--option","allow-import-from-derivation","false","--option","substitute","false","--json","--expr",M1_EXPR].
Exact UTF8 M1_EXPR includes final LF:

```nix
let
  f = builtins.getFlake "git+file:///home/aither/workspace/ai/vpsfree.cz/repos/confctl.git?rev=38f426d13ab7aa21de27e240313c450e8f9102c6";
  c = f.packages.x86_64-linux.confctl;
  d = c.deps;
  route = x: { inherit (x) drvPath outPath; };
  names = [ "tty-pager" "tty-screen" "strings" "strings-ansi"
    "unicode_utils" "unicode-display_width" "io-console" ];
in {
  flakeSource = toString f.outPath;
  nixpkgsSource = toString f.inputs.nixpkgs.outPath;
  deps = (route d) // { inherit (d) outputName outputs; };
  ruby = route c.ruby;
  gemPath = c.ruby.gemPath;
  gems = builtins.listToAttrs (map (name: {
    inherit name;
    value = route (builtins.getAttr name d.gems);
  }) names);
  envPaths = map toString d.envPaths;
  confFiles = route d.confFiles;
  bundler = route d.bundler;
}
```

Require deps.outPath=D, same source/N, ruby.outPath+/bin/ruby matching Q2, gemPath=lib/ruby/gems/3.4.0 and actual outputName/outputs. Missing attr/input/option or mismatch stops; no census/guessed .drv/gemdir override.

## Exact future invocation and ownership

CWD=/home/aither/workspace/ai/vpsfree.cz/repos; DEVNULL stdin; direct argv. Copy environment/intentional_absences exactly from [Q2 selection](evidence/go-comparison-native-q2-selection-v1/selection.json),6496B/SHA11c36b53f9f62e990dffc6e4c7827b09d40bc1d36de59ae91bbeecc47190a49f, changing ONLY XDG_CACHE_HOME=R/cache and TMPDIR=R/tmp. Preserve HOME/config/NIX_PATH/locale/PATH/XDG_CONFIG_DIRS exactly; no dev-shell/credential/hook/Go/CGO/profile/pin override.

Bind NEW absent R/nonce/owner/expanded argv/environment per selection. Proposed M1 R=/tmp/2026-10-09-evaluate-confctl-rewrite-language-comparison-native-declared-gems-metadata-lead-v1; unallocated. Revalidate NIX/source/config/input hashes; credentials descriptor/hash-only, local token checks before stream disclosure. Packets frozen.

Review command-specific recorder: unchanged Q2 recorder asserts old argv. Exclusive0700 R/cache/tmp/output;0600 invocation/whole separate stdout.raw/stderr.raw/running/status/identities/before-after receipts. Preserve startup error/native status/signal/duration/full hashes/modes/missing streams. Own direct handle/sole Wait/capture join; cleanup/receipt/guard errors separate; no normalization.

M1 selection may permit existing store/daemon metadata, local immutable source/cache/.drv declarations; no IFD/realization/download/substitution/network. Renew installed loader/default/daemon acceptance: Q2 grants no follow-on or effective-policy proof. Source rollback cannot undo store/cache effects.

## Conditional component or aggregate route

After M1 separately accept finite returned-path/spec/member lstat/readlink/hash observations, full chains/modes and decimal-string dev/inode/nanoseconds. Absence stops dependent work; no sibling/fallback.

A: Seven present declared outPaths + /lib/ruby/gems/3.4.0, in M1 names order, may supply existing38 GemRoots[]/original.rb Gem.use_paths(first,all). Require c.deps.gems identity/envPaths membership/Ruby/group and all spec/dependency/member/notice checks; no shadowing. z126/byn version/hash agreement is insufficient. Method-harness binding does not validate operational wrapper, which still requires D.

B: Prefer present/sufficient D or separately accepted finite assembly. PREPARE [NIX,"derivation","show","--offline","--option","substitute","false",DRV], DRV from M1. Bind actual JSON version/outputs/system/builder/args/input sources/derivations/structured attrs; reconcile chosenOutputs/postBuild. Further reads require separately selected finite returned-edge paths; no recursion/census/invented JSON.

Then separately select:
[NIX,"build","--dry-run","--offline","--no-link","--no-write-lock-file","--option","allow-import-from-derivation","false","--option","substitute","false","--json",DRV+"^"+OUTPUT].
OUTPUT is accepted output name. Preserve raw dry-run output, even without JSON; reconcile missing derivations/present source/build/runtime inputs. Offline alone prevents neither builds nor fixed-output network activity.

Only a new grant may remove "--dry-run". Admit D plus enumerated local assembly derivations; other inputs/sources must be present/accepted. Explicitly authorize Perl/shell/Ruby/scripts/sandbox/store/log/tmp effects. No implicit fetcher/gem/compiler/runtime build, .env/wrappedRuby/confctl/profile target or package tests. Other missing inputs stop before realization.

Missing inputs authorize no compilation. Cache queries/substitution/acquisition need distinct selection; no automatic fallback. Unexpected kernel build stops.

Long/uncertain runs retain dev-session-monitor and established unavailable-watcher/minimal-output parent fallback, without renewed research. First startup/native/guard/receipt/refusal/forbidden-effect failure stops. Cancel only owned direct handle for explicit cancellation/selected forbidden activity; sole owner joins/captures. No group signal or daemon-descendant inference. Client exit cannot prove builder termination: report unknown outstanding effects. No timeout/retry/background cleanup/service/profile/store repair.

## Provider acceptance and limits

Unchanged38 requires seven regular specifications/<name>-<version>.gemspec: tty-pager0.14.0, tty-screen0.8.2, strings0.2.1, strings-ansi0.2.0, unicode_utils1.4.0, unicode-display_width2.6.0, io-console0.9.4. Six required members: tty-pager lib/tty/pager.rb and pager/{abstract,basic,null,system}.rb, tty-screen lib/tty/screen.rb. Binding uses Lstat/regular leaf and exact SHA/mode. buildEnv can produce leaf symlinks: report that gate; no spec copy, silent canonicalization, layout change or validator/protocol relaxation. Component leaves must be regular.

Separately select accepted Q5 literal/argv/private HOME/XDG_CONFIG_HOME/ordered GEM_HOME/GEM_PATH/provider PATH. Bind actual spec/version/full_gem_path/loaded_from/member/realpath hashes, Ruby/RbConfig/encoding and regular loaded ConsoleExtension, never guessed arch path. Reconcile adapter bootstrap/subject environment separately; no operational confctl. Loader closure remains separate; build/load/extconf/version/path cannot prove cfmakeraw, still UNKNOWN.

Keep confctl LICENSE.txt and pager_source.NOTICE/live_terminal_source.NOTICE byte-exact; bind new installed members to original source/notices with changed-byte disposition. No installed-notice/package certificate.

Sequence: lead acceptance -> exact M1 -> route/effect disposition -> optional realization -> Q3/Q5/provider acceptance -> separately selected native/evidence acceptance. Final04 NEVER EXECUTED. Keep26/146 limits, mandatory endpoint observer UNBOUND, broader originals blocking UNPROVED, O03/S08/actual EINTR/EPIPE/compiled-mask/ABI/loader/encoding/aarch64/notices/mixed/race/full-module/full29/final-history gates. Public C before B1; I2 BLOCKED/full47 unaccepted. No migration/API/lock/compiler/provider-policy/public change.

## Static source and release accounting

Static reads under N,0444, bytes/SHA256:

- pkgs/development/ruby-modules/bundler-env/default.nix:2465/8b322b99e921379fffdb65fe48c5c97c28e28b76d664041434abcfebedba2310.
- pkgs/development/ruby-modules/bundled-common/default.nix:5820/203265f99d006fd614e6f9ae288efe37e9f40bb673232c523ff573e1dbb0641f.
- same functions.nix:3317/0472232953073c70e083ccdd88a62b9f89612b81aaa1ea720411054bb171f2df; gen-bin-stubs.rb:1762/3f4419f7b71cac338aa3280b678d0fcdf53fcbe8fda64a5372738bec67d8c954.
- pkgs/build-support/buildenv/default.nix:5287/5ae7ab77c5e2e34af6444351e7530c8243fa586ec1d5853cb759706b8082353b; builder.pl:10292/71e762e76f4efc9178dc2048e3e418811f3cb521e9e80321eb36f9091623eb82.

Retain incorrect nested experiments/confctl-go/AGENTS.md read128/chunk10a4b3/full fatal output; historical separate OS streams ABSENT. Lead authorized DISTINCT root AGENTS.md read0/chunk9ca9ad,3525B/SHA d71be2e431d8a36a23b9ddad7e7c9f09d7ff06e687e4812886b92ddc8508fa4c; no absent-path retry. Prior packet/source/JS/os7/e53671/roster/wait-cell failures remain. Original documentation metadata equality FAILED273/274; accepted-current274/274 does not backdate it.

Release: one absent/O_NOFOLLOW ancestors/O_EXCL0644 literal writer; descriptor equality and independent full literal/count/LF/SHA/mode/identity readback. Finite55 guidance/tracking/portal/packet/Nix descriptors; integer metadata as decimal strings. State excluded/concurrent; report deltas without attribution/restoration/global equality. No other write/repair/retry.

https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
