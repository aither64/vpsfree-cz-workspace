# Private policy-4 reader on Codex 0.177.3

Commit `a389ffb0e8e9f6f40c5b6e5ddabc88812760db30`, tree
`7bfbb971806fea7466247222e20d8b74a070b43e`, parent
`74534bf0b6ec23fc7e9c056c67dfca2defedf074`. The detached
`worktrees/2026-12-11-snajpagent-portal-integration/dev-workspace-enrollment-join`
is clean. Recovery refs beneath
`refs/recovery/2026-12-11-snajpagent-portal-integration/` preserve the
new target as `private-policy4-codex-0177` and the prior detached head
682f6130 as `private-policy4-before-0177`. The repo mutation window was
released after the commit and ref updates.

## Exact selection

| Item | Selection |
| --- | --- |
| Source for composition proof | e51ac1c2f88d81fed34930185a778d303360b403 |
| Policy-4 target | a389ffb0e8e9f6f40c5b6e5ddabc88812760db30 |
| Target derivation | /nix/store/vjpna2vryq6lg93ybfjn7wi7hl9mcdqf-dev-workspace-0.2.0.drv |
| Target output path from evaluation | /nix/store/fgbijsrysvjlpz15y58v54s8aaifag4d-dev-workspace-0.2.0 |
| Shared client | 2281f31582aebbf5d142e75d20457cee855b3293 |
| Raw Codex | /nix/store/0riicvdnsyiz9rv24ghncql5h37m2x7p-codex-0.177.3 |
| Managed native | /nix/store/0q0sj3nf8h8pxm1nbkx90ra3shaibz3s-snajpagent-0.99.9-a78fe113 |

The existing fixture's `mkPackageWithSnajpagent` caller and unchanged
reviewed Team source (SHA-256 ba23d03c9c2657a46bc6f0009de1207e59a3c2d72173f3df77862b5c965316cf)
supply both applications. Both have `activationTransitionFD: 1` and
the managed-session postFixup, marker and direct native link. The
source policy is 5, the target policy is 4. Both select the same 0.177.3
raw derivation and 0177 catalog. The policy-5 app in this evaluation is
0's exact compatibility assembly before the separate Fork deadline
correction. Rejoin the final source and its observer when selecting
the eventual guest. The selected target carries the original Ruby
activation logic, both inventory implementations and the runtime
contract byte for byte from 74534bf0.

## Scope and evidence

The candidate reuses 0's complete checked package/lock and module
selection. Only `llm-agents` and `codex-web` lock nodes changed versus
74534bf0. Both `go.mod` and `go.sum` match e51ac1c2 byte for byte.
The 16 directly imported external Go packages under portal match,
including tests. That supports reusing the existing vendor hash
`sha256-5Wt1oUb5jFF0owOmeB0GBN/2a9O3gS8ObamNVzhXrTc=`
with the same Go packaging recipe. The 0.177.3 naming and experimental
install protocol changes are those already reviewed on 200bc3dd.
The selected source's unrelated live-switch and native Goals/Queue
verification extensions stay outside this private reader. This
changes neither managed persisted formats nor policy behavior.
Codex's upstream 0010 migration remains attributed to its original
[rollout](../../archive/2026-12-14-astra-63-aitherdev/rollout.md).

The commit comparison, byte checks, pin script, Nix/Python syntax,
Go formatting and zero-job fixture selection passed. Initial
evaluation with import-from-derivation disabled stopped at the
existing Pi source. Its exact already present output was verified,
then evaluation completed with the existing caller’s import setting
enabled, zero jobs, no builders, offline, substitutions/fallback
disabled. No package or fixture realization, Nix roots, native run,
guest, publication, site edits or machine action. Retained the original
0.175.0 policy-5 source and policy-4 target links.

Exact command scripts, selection JSON, proof logs and full-index
patch are in `/tmp/s5-private-policy4-0177.PAXKuH8u/`. The patch
SHA-256 is 4e186a94ef2976e75c27dc9adf02d55e1a202616822b87a447958d83105abcd7.

## Exact vendor byte confirmation

Pinned Go 1.26.6 ran `go mod vendor` once from a disposable Git archive
of the exact reader using implementer 0's file-only module proxy.
The resulting tree matched the rooted policy-5 result at
`/nix/store/6bnhk6d5q5yjnk1fjrlmvxk3v4sbvapd-dev-workspace-0.2.0-go-modules`
recursively and by NAR SHA-256. Both hashes were
`sha256-5Wt1oUb5jFF0owOmeB0GBN/2a9O3gS8ObamNVzhXrTc=`.
The module files and reader checkout stayed clean. The first cleanup
hit Go's read-only cache directories. Releasing owner write permission
on those disposable directories allowed cleanup to finish. No package
build, fixed-output realization or new root. See
`/tmp/s5-private-policy4-0177.PAXKuH8u/exact-vendor-comparison.log`.
