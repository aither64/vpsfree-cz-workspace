# Package A Gate1 tool-closure handoff

**PREPARED_UNLAUNCHED.** Lead accepted the exact-head dry-plan and released
sealing only. Lead owns one fresh Luna/low native watcher; do not self-launch.
This is not tool-closure/runtime/CI/publication acceptance.

Candidate remains clean `cf51447975c6ee4c660c1ec86148a516ac2a8fd5`, tree
`2972e9476e816ac0b411480f3a26e9db2689a9b9`, over exact staging762.
The zero-finding review packet remains SHA256
`abc5c98367148bcbe9481d155623e1def2c66d6d57b7a8b643a25eb78f7501e7`.
Post-review brief SHA256 is
`1b028c05c0b20bbb201484809f866783bcd72641d83af43be86e8165cb1caaa0`.
All eleven owners/164 paths/NO MIGRATIONS and qualification/NAR/FOD/source
availability limits remain in the corrected review packet.

## Exact accepted dry-plan

One inline `path:.#livepatch-ci-tools^out` normal dry-plan ran once, PASS0,
3324ms child/4321ms wrapper. No realization or closure script ran. It selected:

- drv `/nix/store/3favrd0l519kd9s7n8gybi2s7s0z328r-livepatch-ci-tools.drv`;
- sole output `/nix/store/ak39pcvaw63k8a963xnchxcwj3grs0jg-livepatch-ci-tools`;
- complete build set: that one buildEnv join; complete copy set: empty;
- exact five final locked binary leaves: coreutils, diffutils, findutils,
  gnugrep and jq; existing Bash/Perl/builder.pl/stdenv-linux-no-cc support;
- 53 already-local support-closure paths; no scheduled compiler/kernel/livepatch
  producer/system/image/VM/unrelated build or copy.

Configured substituters are `https://cache.vpsadminos.org`,
`https://cache.nixos.org/`, `https://cache.numtide.com`. Their identities and
trusted public keys/defaults are frozen; fallbacktrue/defaultjobs64 are
explicitly overridden to fallbackfalse/jobs1/cores2 for the admitted realization.
No offline option disables the configured caches. Both original source roots
passed local validity in the plan preflight and retain their exact targets.

| Plan receipt | SHA256 |
| --- | --- |
| `post-review-tools-plan-1/plan-1.spec.json` | `8aff9270f8a15a566d7f5e0cdde814c0cffae21d14f2561af3a975fe6c7a1f99` |
| `post-review-tools-plan-1/plan-1.run.status.json` | `b59e4451d303b8802409196b6b2f781710ed00dc9317f65b2c62e8bd67d9b478` |
| `post-review-tools-plan-1/plan-1.run.plan.stdout` | `09b677e7523e5a7f340cbb5e63d8cd0ebac7172ae46380dfd2ec3a9aefc7bc41` |
| `post-review-tools-plan-1/plan-1.run.plan.stderr` | `f6321ec820d833e74635b7cf4d403fb95ebecd9e927a3bc190bde511c6380667` |
| `post-review-tools-plan-1/plan-1.metadata.stdout` | `11b5e171f6f80b04e8f1ccb9e0e6b7edf8072153273aeaacd336c3cfbcf7a62f` |
| `post-review-tools-plan-1/plan-1.support-closure.stdout` | `6af52974fc71521254e0b4fc66b7032ff20e5cabb3b62103ea15cfb5eba6e9ba` |
| `post-review-tools-plan-1/plan-1.accepted.json` | `f4ec38343782854956880c38957599e7e35149b3353db72865a37d496cb43cf1` |
| `post-review-tools-plan-1/plan-1.support-classification.failure.json` | `f0fe687d780aeb7599931e66e890fb243d2db6bf5f5fbbed330a3b7c8ff519f9` |

The support-classification wrapper remains FAILED: it incorrectly treated a
libgcc runtime library as a compiler. Corrected receipt uses only held
metadata/directory evidence, with no second plan/query or predicate fallback.
The separate nested-environment static preflight failure also remains FAILED
(`post-review-tools-1/preflight-environment.failure.json`, SHA256
`41b005bddeaf0f71cb714859710b9ab7781d2cf0ac2c137b9b525b30ab3f7273`).
The original draft and channels remain unchanged. The final namespace is fresh.

## Frozen watcher source

Source JSON: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos-final/.gems/a-refresh-20261210/post-review-tools-2/tools-2.source.json`.

```json
{
  "argv": [
    "/nix/store/9g53s4a9kv7k5xbfjhyaxjymgw62di6r-bash-interactive-5.3p9/bin/bash",
    "--noprofile",
    "--norc",
    "/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos-final/.gems/a-refresh-20261210/post-review-tools-2/tools-2.capture.sh"
  ],
  "cwd": "/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos-final",
  "inputIdentity": "Exact reviewed cleancf514479/tree2972/indexc8bd; accepted sole dry-plan drv3fav->outak39p/builds1/copies0; original failures preserved; fresh real-boundary one declared bootstrap/full exact runtime env guard; all review/design/lock/localrefs/both source roots/cache/plan/drv/out/resource guards; jobs1/cores2/noIFD/builders empty/fallbackfalse/nolockwrites;900s+300s/4GiB floors; one realization+unchanged closure; no retry/replan/VM/CI/push/publication",
  "kind": "local",
  "revision": "cf51447975c6ee4c660c1ec86148a516ac2a8fd5"
}
```

The launcher uses `--noprofile --norc`, sources the normal declared environment
exactly once, then compares the full expected runtime environment (including
exact PATH) before any realization. Static PREP neither sources that environment
nor compares its own PATH. All non-PATH values and the original expected PATH
remain unchanged. A runtime mismatch stops; there is no normalization/default.
Python and Bash syntax checks,62 frozen input hashes, clean source/index/all12
local ref guards, root targets and resource floors pass. No launcher/environment
probe, Nix plan/query, realization or closure execution was repeated while
sealing the final packet.

| Frozen final file | Bytes | SHA256 |
| --- | ---: | --- |
| `tools-2.capture.py` | 7356 | `d89246fc70f92394591fefc0011ceda2bef2e366cb8cb81b7c5bfb201664d345` |
| `tools-2.capture.sh` | 1553 | `25fd9f4ff094144eb6193aa92768d84d216329f7943d05aedd0bc3241cdcbbf2` |
| `tools-2.source.json` | 969 | `fd5b3c58fd6cd2219dc486cb8fc370dc66e60ec4c53e9f2edcfa8d5010331b53` |
| `tools-2.spec.json` | 33112 | `0de964ff1616fa2040c735dddaf8437bdfb99338c3fd36552d19b172030a32ff` |
| `tools-2.static.json` | 1991 | `34d1e0c14ff2773567b68c134286f37943744eb6c2fe2472195d1a139e94e973` |
| `tools-2.frozen.json` | 1379 | `b3157e46cde6e32b0ab1d0cfd5369cc343faf34035730070e2500a46731d13ff` |

## Runtime steps and retained effects

Before realization, check both source paths, all53 admitted support paths and
the exact drv for local validity; do not acquire a missing input. Then execute
one exact installable realization:

```json
[
  "/nix/store/si1hl3j5nr6kp2b9ng8w8ilaz9g7a6xp-nix-2.34.9/bin/nix",
  "build",
  "--json",
  "--log-format",
  "raw",
  "--store",
  "daemon",
  "--no-update-lock-file",
  "--no-write-lock-file",
  "--option",
  "allow-import-from-derivation",
  "false",
  "--option",
  "builders",
  "",
  "--option",
  "fallback",
  "false",
  "--option",
  "require-sigs",
  "true",
  "--max-jobs",
  "1",
  "--cores",
  "2",
  "--out-link",
  "/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos-final/.gems/a-refresh-20261210/post-review-tools-2/tool-bundle",
  "path:.#livepatch-ci-tools^out"
]
```

Require the sole JSON drv/out to equal the accepted plan, actual/announced
build paths to stay within the single join, and no copied path. Validate the
new output, its exact link/target and daemon-recorded GC root, then run only:

```json
[
  "/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash",
  "/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos-final/tools/livepatch/tests/ci-tool-closure.sh",
  "/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos-final",
  "/nix/store/ak39pcvaw63k8a963xnchxcwj3grs0jg-livepatch-ci-tools"
]
```

Realization budget900s; closure budget300s; memory/free floors4GiB each;
one job/two cores; ordinary daemon, configured substituters, builders empty,
fallbackfalse, noIFD and no lock writes. Expected cost is one small local join
and seconds to a few minutes of the unchanged source checks, not a local kernel
or VM campaign. Static resources:56,781,201,408B available RAM and
125,418,831,872B free. First guard/root/ref/plan/env/resource/output/closure or
unexpected build/copy failure stops. No retry/replan/source recovery or cleanup.
Admitted deadline/resource interruption records child/process-group and daemon
uncertainty for reconciliation; never claim uncertainty is a clean failure.

Fresh output root (absent at preparation):
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos-final/.gems/a-refresh-20261210/post-review-tools-2/tool-bundle`.
Keep it for accepted Gate1 proof, later publication/current-head consumers and
any unfinished effects, until separate disposition. Original retained39f and
source2 roots remain unchanged. Closure `TMPDIR` is the fresh `scratch` child;
the unchanged script's own EXIT trap performs its ordinary temporary cleanup.
Wrapper records leftover entries and preserves them rather than cleaning them.
Historical argument-free exit2 remains usage-only, not PASS.

Expected channels, all absent at preparation:

- `tools-2.run.launch.json`;
- `tools-2.run.{input-validity,realize,output-validity,output-roots,closure}.{stdout,stderr}`;
- `tools-2.run.root-proof.json` after validated output/root;
- `tools-2.run.status.json`, with argv/timings/hashes/resources/actual paths,
  temporary-cleanup result and uncertainty.

No active realization/closure command, run channel, output-root or scratch
exists. Core packet files are0444. Lead must launch the source JSON once via a
fresh native Luna/low watcher, join it, then return terminal receipt consumption
to implementer0. No result or qualification is inferred from preparation.
No push/CI/VM/publication/default integration/deployment/lifecycle is authorized.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/)
