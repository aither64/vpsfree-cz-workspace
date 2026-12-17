# Paired Aitherdev verification handoff

The lead owns a single fresh Luna/low execution. The prepared command
runs the exact host and profile verification without activation. Use
[registration.json](registration.json) for the frozen invocation identity,
canonical cwd and argv. For the active-parent native fallback, preserve the
same source argv and one-attempt identity. The installed profile 383 catalog
is schema 6, digest
`150d39be29740ba97d00cb69f043705f38d8c54f518a20098c3f856cb1536d4a`.
The verification utility is
`dw_13fd26dc979c8f42bf9223b9d8c4bbd758ec35dac3231f43`, GPT-6 Luna/low,
operation lifetime, limit one and full access. Its TOML has SHA-256
`ed696cf21c9e68f634f35edfa0072d5005db394464615159fbad59835ae4c8bf`.

## Exact inputs

- Configuration `b58f15f1b7ea958ffaa9acd129821392be5e3bef`, tree
  `b5ac307f4dbfafbf7e0be63694f848d19c8acdf0`, source
  `/nix/store/j2rk61aayzkjh2nzv0ymf92c13ixis2l-source`, NAR
  `sha256-S5bTlYPaukzAvwUO0udpwEFJm+32oS7duC+4uRLXxqY=`.
  The clean worktree is checked against the exact commit and tree.
- Profile-383 workspace `f31ae80a507af7a469b3fb1aa14279ea5ee17baf`
  composition `/nix/store/dchk0hrxfayw1q0p6j3kyfxwfpg4kcll-source`,
  NAR `sha256-93YeYBxx0pD6umUU+y9bL/J6jFHRaJ+uhXznikN+uXw=`.
  Both consumers pin generic runtime `570ec81be95797eedb480834cf7c8cd70bf5d05a`,
  NAR `sha256-zOQd8bKpG6F+DNDPjjJR6bRQG2ZXl/Axl1ZjNCIcmhw=`, and
  SDK `2fb88e148acb1eb17ff89f1bdd228a1ccbab6ffb`. App retains
  extension `eabf68d8` and Snajpagent `a78fe113`. Host retains
  Snajpagent `a7c2d628`. The deployment checker passed on this pair.
- [Inputs and SHA-256 values](inputs.sha256), manifest SHA-256
  `a42d1cbf35e563af86d174085b78b47ce60ca6f94d04fde37efd95c970b17287`.
  [Launcher](paired-build.sh) SHA-256
  `13663a9caa68bae03d1c04e7ffce5f09ff133f5127a3dc7c91326001d2ea2521`.
- [Exact derivations and outputs](outputs.tsv) cover the host, rollback,
  app and five site checks. Host output is
  `/nix/store/k2nnvmgab48lyjbzx1idpni7bwf619bs-nixos-system-aitherdev-26.11.20261211.66c57d8`.
  App output is `/nix/store/ik6crnj1ikz2cwcqz2i2ya20s3makzdv-dev-workspace-0.2.0`.
  Rollback remains `/nix/store/5pzrqssyskbbi66kv3zfc1f52pqwcif5-auto-rollback.rb`.
  Confctl inventory is already valid with an empty offline plan. After exact
  offline realization the normal Confctl command registers the local
  generation with zero jobs and substitutes disabled.

## Admission and evidence

The fresh cache-aware plan contains 85 local jobs and one signed
`jq-1.8.2-dev` output
`/nix/store/bzk2jf62ksz06jqlkz9bf7xk8iidhcwk-jq-1.8.2-dev`.
Its signed NAR is `sha256-DOpvjWzM/w9CjGphQoW4u2+/1ikd1rRalbIgBvg18TQ=`,
4,183 download bytes and 15,264 NAR bytes. The unseeded offline plan
contains 786 jobs and is refused by the actual 85-job allowlist.
Fresh cache signatures and reference validity must precede the one exact
cache copy. The launcher then rechecks the combined and individual plans
offline with substitutes disabled. Any expansion beyond the frozen work
refuses, including kernel work. Preflight had 230,844,665,856 free bytes.
The planned budget is four local jobs with eight cores per job. Allow
roughly 15–35 minutes. Quiet output alone sets no deadline.
[Cache plan](paired-cache.plan) · [Local allowlist](paired-cache.drvs) · [Offline negative](paired-offline.plan) · [Signed NAR](jq-dev-narinfo.json)

The fresh attempt path is
`/home/aither/workspace/ai/vpsfree.cz/work/2026-12-14-nixpkgs-26-11-upgrade/gcroots/monitor-handoff-paired-b58f15f1`.
The launcher creates it exclusively and preserves its full log, terminal
phase and exit, independent roots, Confctl descriptor, native and registration
comparison and exact host/app closure and service diffs. The watcher joins
the single original command session and reports authoritative exit and any
remaining owned work. Preserve partial roots and receipts on failure.
A launcher refusal or uncertain process identity leaves the attempt fenced.

The launcher verifies both tools derivations, dumped archives, 790088-byte
NAR, exact 46 self references in 13 wrappers, four adapter-wrapper changes,
byte-identical Ruby payload, and equal 18 direct and 194 recursive
dependencies. It binds the two raw coordination digests separately, verifies
the integration/extension commands and migration link, checks all four moved
skill subtrees, and requires the precise five-line monitor skill change.
The deployed Team catalog and watcher TOML are compared independently from
the coordination descriptor. Other gates cover fixed-read declaration,
Team authority, helper and unit, installed sudo policy, native hashes,
runtime policies and the saved-scope reader. [Tools gate](verify-tool.py)

The read-only SSH probe bound effective GRUB entry zero to generation 385
and the running `4qzhnl76…` output. The earlier kernel boot from `r4rd3qyn…`
was recorded separately. The candidate top-level path differs from 385, so
the equality-based system activation shortcut is unavailable. The launcher
records the actual closure and service results before any separate activation
decision. The current peer claim and recovery state remain fenced.
[Bound readback](installed-ssh-preflight.txt)

Syntax, manifest readback, plan-reader positive and expansion-negative
controls, and absent-attempt verification passed. Build-time tests and
realized byte gates are pending the lead's single attempt.

## Publication

Ordinary pinned-shell SSH with Overcommit enabled fast-forwarded only
`refs/heads/2026-12-14-nixpkgs-26-11-upgrade-monitor-forward`
from `58c08536ea0f5aef0f810841550175d0c804d77b` to `b58f15f1`.
Fresh SSH readback confirms default `master` and `HEAD` still at
`b80909dee780ee7422fd944006bc4eda15d58024`. Daily update is scheduled or
manual and the exact-head run query returned none.
[Push receipt](publication-push.log) · [Remote ref readback](publication-after.tsv) · [Workflow query](publication-ci.json)

[Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-14-nixpkgs-26-11-upgrade/)
