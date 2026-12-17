# UTF-8 continuation of the paired Aitherdev verification

The lead owns one fresh Luna/low execution using [registration.json](registration.json).
The continuation uses the already built and rooted pair. It admits zero Nix
build jobs and zero substitutes and only registers a local Confctl generation
before the installed comparisons. System/profile activation and the machine
claim remain separate.

The predecessor joined exit 1 after 377 seconds at `confctl-generation`.
The last successful plan was empty. App, tools, host, rollback and all five
site checks had joined and were rooted. The realized tools check passed,
including archive NAR and size, 13 wrappers and 46 self references, 18 direct
references, 194 requisites, and the exact two raw coordination digests.
Confctl had resolved the settled inventory and then failed on
`"\\xC3" on US-ASCII` before local generation registration.
[Terminal receipt](predecessor-terminal.txt) · [Failure](predecessor-failure.txt) · [Realized tools](predecessor-tools.txt)

The continuation preserves the original
`gcroots/monitor-handoff-paired-b58f15f1-git` directory and bindings.
Readback verified 19 named registered root links and their NARs. Each of the
eight enumerated outputs matched its recorded deriver. The app is
`/nix/store/ik6crnj1ikz2cwcqz2i2ya20s3makzdv-dev-workspace-0.2.0`
with NAR `sha256-tkbfttYb1P1YJtrxgdZL+dQUXH/Yu4d3wqMS7dYMqmE=`.
The host is
`/nix/store/k2nnvmgab48lyjbzx1idpni7bwf619bs-nixos-system-aitherdev-26.11.20261211.66c57d8`
with NAR `sha256-qTk3BsFopU+urd+vkjiB72saJYwWWei4+Eo4qoLW7Bo=`.
Its exact root differs from system 385, so the equality shortcut remains
unavailable. The script rechecks the old receipts and every reused registered
root before running Confctl. [Reused roots and NARs](reused-paths.tsv) · [Original receipt hashes](reused-receipts.sha256)

The tool command runs inside the pinned configuration shell. It explicitly
sets `LC_ALL=C.UTF-8`, `LANG=C.UTF-8` and the fixed glibc locale archive.
The control observed Ruby UTF-8 and Unicode normalization, then sent
`n` to the exact `confctl build --max-jobs 0 --cores 8 cz.vpsfree/machines/aitherdev`.
Confctl displayed the selected machine, reached confirmation and returned
`Aborted` with expected exit 1. Its log shows two evaluation calls and one
zero-work inventory call. The before/after plan was empty and there was no
generated configuration, system or profile change. [Locale control](locale-control.log) · [Parse and decline](confctl-decline.log) · [Command trace](confctl-decline-command-trace.txt)

Only the monitored source accepts confirmation. Its new attempt directory is
`paired-verification-utf8/attempt`, absent at freeze. Confctl can create one
local generation in the owning worktree. The watcher joins one command,
retains the terminal receipt and logs, and reports any uncertain effects.
The continuation requires the original system 385 and profile 383 identities,
zero-work plans, matching generation inputs and rollback, fixed-read
declaration/authority/helper/unit/sudo bytes, boot and closure comparisons,
compatible native and registration evidence, and unchanged reader identity.
The fresh result remains pending the lead's attempt. Estimate 3–7 minutes.
[Frozen input manifest](inputs.sha256) · [Continuation](continue-paired.sh)
