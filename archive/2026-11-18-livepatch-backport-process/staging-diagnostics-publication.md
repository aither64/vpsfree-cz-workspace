# Diagnostics feature publication receipt

The exact reviewed diagnostic pair was published on root's explicit feature-
publication release. No source, head, tree or message changed. No merge,
staging push, VM, manual CI operation or lifecycle action occurred.

- Repository: `git@github.com:vpsfreecz/vpsadminos.git`.
- Feature ref: `refs/heads/2026-11-29-livepatch-staging-diagnostics`.
- Exact published and freshly read-back head:
  `36f2e581d38ecff760b6319e88159bbae91ba3fc`.
- Tree: `97c60afce638b1561253347d36aa7714b0f69ff6`.
- Worktree/index clean before signing, before push and after verification.

## Hook trust and environment

The installed, executable Overcommit pre-push hook remained active, without
`core.hooksPath` override or bypass/skip variables. `.overcommit.yml` matched
HEAD exactly. The complete existing hook environment loaded Ruby 3.4.12,
Bundler 4.1.1, Overcommit 0.76.0 and REXML 3.4.4. `RUBYOPT`, `BUNDLE_GEMFILE`
and `BUNDLE_PATH` were unset, as in the successful commit-hook environment.

The existing infrastructure gem directory supplies Overcommit/Bundler; Ruby's
Nix standard gem directory supplies REXML. Both must remain in `GEM_PATH`:

```text
/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-18-livepatch-backport-process/vpsadminos-infrastructure/.gems:/nix/store/gwf0a88s0h4jnb91h5mviyb1nxvi1431-ruby-3.4.12/lib/ruby/gems/3.4.0
```

`GEM_HOME` remains this diagnostics worktree's own `.gems`; the infrastructure
gem directory was used read-only. No gem installation or peer-worktree write
was necessary. Exact PATH and environment are retained in the raw receipt.
Normal `overcommit --sign` under this complete environment returned exit 0 and
`Updating signature for configuration file...`; no bypass was used.

## Publication and terminal state

The remote feature ref was absent before push. Exact command:

```sh
git push --porcelain origin HEAD:refs/heads/2026-11-29-livepatch-staging-diagnostics
```

The normal push returned exit 0 in 3.024 seconds and reported the new branch.
Fresh `git ls-remote --heads origin refs/heads/2026-11-29-livepatch-staging-diagnostics`
returned:

```text
36f2e581d38ecff760b6319e88159bbae91ba3fc	refs/heads/2026-11-29-livepatch-staging-diagnostics
```

Signing/environment tool call `de9fae` and publication/readback tool call
`2c49a7` completed with exit 0. All spawned subprocesses were synchronously
joined; no ongoing tool session, watcher or long command was started or remains
owned by this package. No CI observation or request was made.

Raw receipts: `/home/aither/workspace/ai/vpsfree.cz/work/2026-11-18-livepatch-backport-process/.staging-diagnostics-prep.oq9tvcbg`.

| File | SHA256 |
| --- | --- |
| `publication-environment.log` | `a3f633c57423d2a39917265e85f5836b4214c0fd52ebf17c8dfb75854d49ab76` |
| `publication-sign.log` | `a3cef0c54a31f4fbeccc8d01a269b65ee022ebbaa36ada3b78c2eae348eb0d4f` |
| `publication-sign-receipt.json` | `5162af6baddf8d9ea0059203ecb16a944560a9d08636a819231a1948b05541d9` |
| `publication-push-command.json` | `42b30a2676cace4483b42cca33ea0e026d39420aef7bbd5c4594897f6279bcd5` |
| `publication-push.log` | `229b4e4b20a43d6117925c547b2713cfe27786568e9106971f07305a19a51183` |
| `publication-push-result.json` | `b1b546cb98125ee1968ecd432d4387d958ed060dfd2ad4f4829950a413946057` |
| `publication-remote-ref.log` | `4de94c044a66507cae624e35ce767e2db07578beb1e14c8d09d210fc6eabef23` |
| `publication-final-receipt.json` | `fd6d719bc496c149065e23096232f077fcb1baa9d57b176a8742bdb4eff2dfde` |

Implementation/history/quick-check and original VM non-reproduction evidence
remain in `staging-diagnostics-review.md`; publication changes no acceptance
claim for those receipts. Root owns tracking, integration approval and next steps.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-18-livepatch-backport-process/


## Existing staging-target hook preparation

Prepared only `/tmp/vpsadminos-staging-livepatch-fixes.VK7VafJV` after root
released the repository claim, at 2026-11-29T14:03:45.312527+00:00.
It remains clean on branch `staging`, head
`72e49d574a7c965a3869b56195ec72b46bc5632d`, tree
`118daa76292f9b42c5efdeb82383eca7816c41b7`. Cached `origin/staging` is
`a54f3d6722243d122bca65e2b69a0408392860ec`; no fetch was performed.
The common Git repository and canonical SSH remote were verified. The target
configuration equals both its HEAD and cached origin/staging bytes.

Normal `overcommit --sign` passed under Ruby 3.4.12, Bundler 4.1.1,
Overcommit 0.76.0 and REXML 3.4.4, with target-local GEM_HOME and the same
complete read-only GEM_PATH above. Pre-commit, pre-push and post-merge hooks
are executable; no core.hooksPath override or bypass/skip variables exist.
`git hook run pre-push -- origin git@github.com:vpsfreecz/vpsadminos.git`
with empty stdin returned 0, validating the ordinary hook without pushing.
No fetch, merge, push, source edit, claim acquisition or lifecycle action ran.
All commands/subprocesses completed; source call `445609` exited 0. Root owns
fresh claim acquisition and its critical section.

Exact commands/environment/statuses/hook/config hashes:
`/home/aither/workspace/ai/vpsfree.cz/work/2026-11-18-livepatch-backport-process/.staging-diagnostics-prep.oq9tvcbg/target-hook-preparation.json`.


## Final local staging target: reusable hook environment

After root's reconciled/released critical section, the local target is now clean
on `staging` at `36f2e581d38ecff760b6319e88159bbae91ba3fc`, tree
`97c60afce638b1561253347d36aa7714b0f69ff6`. This supersedes the earlier 72e
local-target status. Root reported remote staging still a54; this preparation
performed no network operation, fetch, merge or push. Prepared at 2026-11-29T14:08:29.370363+00:00.

The exact reusable wrapper is executable and retained at:

```text
/home/aither/workspace/ai/vpsfree.cz/work/2026-11-18-livepatch-backport-process/.staging-diagnostics-prep.oq9tvcbg/staging-hook-env
```

It changes cwd to the exact target and execs the caller's argv under the same
fixed declared environment used for signing and actual hook verification.
It accepts no command by default, so invoking it without arguments cannot dump
the inherited environment. Its source SHA256 is `c61abc63e7424ad440714564cdf85beb90aa95860921d9100fe13f3794b8af87`.
Use that wrapper as the argv prefix for root's actual critical-section Git
commands, keeping their hook environment identical to the verified one.

The exact tested empty-input hook argv was:

```sh
/home/aither/workspace/ai/vpsfree.cz/work/2026-11-18-livepatch-backport-process/.staging-diagnostics-prep.oq9tvcbg/staging-hook-env git hook run pre-push -- origin git@github.com:vpsfreecz/vpsadminos.git
```

Normal Overcommit 0.76.0 `--sign` and this actual hook invocation each returned
0 under the wrapper. The probe confirms Ruby 3.4.12, Bundler 4.1.1, Overcommit
0.76.0 and REXML 3.4.4. The hook is executable and no hooksPath override,
RUBYOPT/Bundler preload or bypass/skip variable changes its selection.
Head/tree/clean state remained exact after signing and verification. Root owns
fresh claim acquisition and any later critical commands; this package acquired
no claim and performed no fetch/merge/push. Tool call `70a4eb` completed exit 0;
all its subprocesses were synchronously joined and no operation remains running.

Exact wrapper environment argv, command/status output, hook/config hashes and
clean-head proof: `/home/aither/workspace/ai/vpsfree.cz/work/2026-11-18-livepatch-backport-process/.staging-diagnostics-prep.oq9tvcbg/final-target-hook-preparation.json`.
