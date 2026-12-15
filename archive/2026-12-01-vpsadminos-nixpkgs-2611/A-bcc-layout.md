# BCC tracing discriminator: terminal availability stop

**Consumed once: FAILED, exit 1 after 44,659 ms.** The metadata projection
passed in 43,567 ms; the sole exact-output local validity check failed in 117 ms.
Physical layout and dry-plan stages did not run. Correction capacity is parked
pending architect/lead disposition; the conditional product edit is not released
by this result. No query, retry, repair, alternate locator, acquisition, build,
CI action or cleanup was performed during consumption.

The ignored `bcc-layout-1/layout-1.consumption.json` receipt is 21,654 bytes,
SHA256 `9fd6fda3e26f938015dbd851c03353338590f9d3569375663bd51fe6513f7ecb`.
It binds all 26 frozen inputs, eight core frozen files, 16 local ref guards,
three retained root-link targets and all eight run channels. Exact clean head,
tree and logical index below remain held. No fresh store-validity or output
layout query was used to verify held state. Watcher session 12283 is reported
joined; status has `stillRunning: null` and `lastChildStatus: 1`.

## Terminal observations

The projected kernel is revision-1 6.18.49, exact
`/nix/store/nr7jr8kcd14dxvv88scgx6m7ffkxrz5y-linux-6.18.49/bzImage`.
Selected package source is `/nix/store/qakjiwj73asprzx1j6zrh44va82qm9nj-source`,
revision `64ac961a07ffd23b52f06ae9f6e6fc84dad7906e`, NAR SRI
`sha256-ZFSdGT2a6iMRkmZY7tVc6Tuxuh2+udijk/COzwU+9Uo=`.

| Projected identity | Exact value |
| --- | --- |
| Observer host Python | 3.14.10; `lib/python3.14/site-packages`; drv `/nix/store/cs2q56d7llvqlrbq50jzpn9fzvr7k9dn-python3-3.14.10.drv`; output `/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10` |
| Selected and module Python | 3.13.18; `lib/python3.13/site-packages`; drv `/nix/store/k6sh2kxr6mv1y7n4dqfvra3bdf9l9pmi-python3-3.13.18.drv`; output `/nix/store/9qkpw9669q6w9nl6bmh2k35nq76i52nf-python3-3.13.18` |
| BCC application and module | 0.36.1; drv `/nix/store/xir8c0m2zzacbhzl9w7rbbh8sg68rw5j-bcc-0.36.1.drv`; output `/nix/store/lc4qgpzjf5igdx57cbr3k27v980g3jjs-bcc-0.36.1` |
| Common BCC source | drv `/nix/store/9lyglxpz12sn12mc4qkivbjcwzpjz5bl-source.drv`; output `/nix/store/76v4cld9whm8n6bpgs59img7hpcgswnp-source` |
| Proposed selected Python environment | drv `/nix/store/3kiirhacx55wsyrnwxr4ghl9hqdmmykp-python3-3.13.18-env.drv`; output `/nix/store/hzlab36app3qk9lfa2rjy75ahhda3545-python3-3.13.18-env` |

Application/module source, version and derivation equality passed; module Python
equals selected Python. The observer's computed old-helper search path ends in
`lib/python3.14/site-packages`; its proposed selected module path ends in
`lib/python3.13/site-packages/bcc/__init__.py`. These are projected expressions.
The observer's host Python is not a receipt for the historical failed helper's
interpreter: the original CI extraction records Python 3.13.18. Do not infer the
physical failed-output layout or a Python-minor cause from this metadata.

The only validity stderr is:

```text
error: path '/nix/store/lc4qgpzjf5igdx57cbr3k27v980g3jjs-bcc-0.36.1' is not valid
```

Validity receipt is `UNAVAILABLE`, `noMaterialization: true`. No layout receipt,
dry-plan stdout/stderr or plan receipt exists. No selected-module presence or
absence was observed. Source correction, its checks/commit/review and runtime CI
were not run. Projection stderr contains only two `linuxPackages.perf is now
perf` evaluation warnings; no build/acquisition diagnostic was emitted.
Resource samples remain above floors: before projection 56,054,476,800 memory
bytes / 117,811,286,016 free bytes; before validity 55,998,312,448 /
117,772,451,840 bytes. Metadata-evaluation effects and all existing evidence are
preserved; no root or product output was created by this operation.

| Run channel (`layout-1.run.` prefix) | Bytes | SHA256 |
| --- | ---: | --- |
| `launch.json` | 681 | `f3c4d69440cff957d5c84a2b1ef576954969c5cc5750c1870915cf3ebb144e1e` |
| `projection.stdout` | 3270 | `0b492a48ad54ce342ac7e4c4d795c520c8fa2c9a94c1f98d6fb8fe3a777852fb` |
| `projection.stderr` | 102 | `f5473e420c581bfd34e008e600bfd59db63767bd285e66c92a320b187ddbb002` |
| `projection-comparison.json` | 4107 | `4ffe69818a5fe92c27b2fc1f8f782c4fad6302637ff0b24c0e2a0e3aec8c02e1` |
| `validity.stdout` | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `validity.stderr` | 82 | `96e8f28d35e82eacb5a001f4145972238ece47d834c464b3338bb973f31c7e8a` |
| `validity.json` | 324 | `45239b8024247769fef087262a58e08c425e99403a5ff974b146e60770c0e43e` |
| `status.json` | 3935 | `d70e7f3f421dff25cf067628a1f2c47b11a560ba1a5b44d89451dd3f80aad10e` |

The residual decision belongs to architect/lead: the exact physical BCC layout
prerequisite is unavailable under the released no-materialization boundary.
No additional operation or conditional edit is proposed or launched here.

## Original frozen preparation

Prepared and unlaunched on 11 December under architect brief SHA256
`5f75d14837bc77f2c3e5eac9d6fc0625e44bf5acdf2110598d03bcd048bec18a`.
Lead owns the fresh Luna/low watcher launch. No product edit is permitted before
the exact package contract, retained output and physical layout all pass.

Candidate cwd:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos-final`.
Head `d7d09a01cf08970746eccdf9c5a25dbd127bfbaa`, tree
`ef7b4eae2c3bede28fe5c2c5c6c78757d1df5fbe`, logical-index SHA256
`4bce9d2a6e31ab1747257da4a604e0727e03b6522e369b26d7b98b7eb324c1e0`.
Source and index are clean. The existing eleven-owner/165-path/NO MIGRATIONS
history is unchanged. Main CI remains FAILED; independently accepted livepatch
evidence remains separately scoped.

## Exact operation

Source JSON absolute path:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos-final/.gems/a-refresh-20261210/bcc-layout-1/layout-1.source.json`.

```json
[
  "/nix/store/9g53s4a9kv7k5xbfjhyaxjymgw62di6r-bash-interactive-5.3p9/bin/bash",
  "--noprofile",
  "--norc",
  "/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos-final/.gems/a-refresh-20261210/bcc-layout-1/layout-1.capture.sh"
]
```

The immutable spec records the exact Nix argv. The launcher enters the normal
declared environment once. It projects the actual kernel-specific 6.18.49
tracing factory and its literal `machine`, including host and selected Python,
BCC application/module/source identities, site-packages paths and proposed
selected `python3.withPackages (ps: [ ps.bcc ])` environment. No standalone
replacement machine is used.

All paths below are relative to the candidate's
`.gems/a-refresh-20261210/bcc-layout-1/` directory.

| File | Bytes | SHA256 |
| --- | ---: | --- |
| `layout-1.source.json` | 821 | `078d7b238c988731681d8723ed3fc7c059e4ff22499d4eb0d211dac8d933816b` |
| `layout-1.spec.json` | 11185 | `a4bcbd988793f0e895687e333262e6f5e5d0c7ed584240954ee63072ecc090c5` |
| `layout-1.capture.py` | 8867 | `997687c55d4f843dbeaf11f1709075cc1c551c4c0ebee60327bcca8310a6fdeb` |
| `layout-1.capture.sh` | 1529 | `697c9d9408efb96fe580de70029d92518861fcd32d0c17446f9783ae312175fa` |
| `machine.nix` | 3099 | `aed18812b1286abed916c99f7cd10d16e3c42109aaa1d0d55ef3881e0ae3527e` |
| `layout-1.static.json` | 1135 | `d9ded4161db6e99bf00995a7caec3a218cd331ff4edcd2c8e6fc6fba136fa3eb` |
| `layout-1.frozen.json` | 2131 | `24f466dcfdbb377f761c9c50bf9018cf4519251879bcfce44291f852512c901a` |
| `parse.stdout` | 2807 | `04000bfe2f56d2c20fe5305debe38fd4da3e913c1a52725b881c9d1787d37402` |
| `parse.stderr` | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |

All nine files are mode 0444. Nix formatting/parse, Python AST and Bash syntax
checks passed during preparation. Resume inspection rehashed all 26 inputs and
confirmed all 16 local ref guards, clean source/index and three retained roots.
At sealing there were no `layout-1.run.*` channels and no owned evaluator was
active. The terminal channels are now preserved and bound above.

## Boundary and expected receipts

One operation, at most 300 seconds including a five-second cancellation/join
reserve; metadata projection expected under 60 seconds. Runtime floors are
16 GiB available memory and 5 GiB free disk. Preparation recorded 55,898,791,936
available memory bytes and 117,845,024,768 free bytes; runtime rechecks them.
Ordinary local daemon, offline/noIFD, jobs zero, builders and substituters empty,
substitution/fallback false, no lock update/write. No realization, acquisition,
root change, unrelated store search, cleanup or retry.

The stages are metadata projection/comparison, one exact BCC-output local
validity check, literal selected-module layout inspection only if valid, then
an out-only dry plan restricted to the selected Python/BCC leaves. Expected
selection is kernel 6.18.49 revision 1, Nixpkgs
`64ac961a07ffd23b52f06ae9f6e6fc84dad7906e`, Python 3.13.18 and BCC 0.36.1.
Application/module source, version, derivation and interpreter must agree.
Any unavailable exact output leaves physical layout unobserved and terminates
before source correction or dry plan. Any other contract, interface, resource,
hash, plan or build/acquisition mismatch also terminates.

Expected fresh prefix is `layout-1.run.`: `launch.json`,
`projection.stdout`, `projection.stderr`, `projection-comparison.json`,
`validity.stdout`, `validity.stderr`, `validity.json`, conditional `layout.json`,
conditional `dry-plan.stdout`, `dry-plan.stderr`, `plan.json`, and terminal
`status.json`. Unrun stages must remain explicitly unobserved.

All three retained roots remain guarded: frozen 34p source, historical d2ed
source2 and exact ak39 tool bundle. Their full paths/targets, the failed-main
extraction and independent livepatch acceptance hashes are frozen in the spec.
No new root is created. Existing failure receipts remain unchanged.

Only full discriminator PASS permits the conditional one-file three-helper
binding correction. The brief requires a new tracing owner after the published
series, independent affected review and a later lead-owned focused-CI decision.
This handoff grants no source edit, runtime qualification or CI action.

No product documentation update is useful before the discriminator resolves
the missing physical-layout evidence; this is session investigation evidence.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/>
