# Review of vpsadminos PR #91

Reviewed head: `477d063b7b70a850188c8a2a550d6066d1c7d801`.
Target/merge base: `0905ff54401866c4825574c2ab6d57f1d258eed7` (`staging`).

## Findings and recommendation

No Blocking, Important, or Advisory code findings. The premise is true and the
fix is appropriate. Independent mandatory review completed all four applicable
lanes using the catalog's standalone gpt-6.1-sol/xhigh reviewer. See
[independent review](independent-review.md) and [packet](review-packet.md).

Local RSpec verification passed: **120 examples, 0 failures** at the exact
submitted head. GitHub CI has not executed.

## Premise

`make qemu` delegates to `os/Makefile` and runs the generated OSVM launcher.
That script starts the machine and calls `machine.join(timeout: nil)` at
`os/modules/system/boot/qemu.nix:268–269`. The parent implementation always
adds timeout to a monotonic Float timestamp, so this call raises
`TypeError: nil can't be coerced into Float` whenever the reaper is present.
The isolated harness reproduces the exact error using the parent's real
Machine source: [parent log](reproduce-base.log).

The regression was introduced by
`8e3d6db5743284a1eb37192799a4928900a9e2dc` when guest-kernel-failure polling
replaced direct `Thread#join(timeout)`. Nil previously meant an unlimited
join, consistent with [Ruby's documented implementation](https://docs.ruby-lang.org/en/3.4/Thread.html#method-i-join).

## Choice of fix

The shared helper at `osvm/lib/osvm/machine.rb:710` owns the wait semantics.
Calculating a deadline only for numeric timeouts restores the nil contract in
its owner. For nil it joins the reaper for one second at a time until completion,
without imposing a total deadline. Each iteration still checks recorded kernel
failure, and completion checks it again. Finite deadlines and zero-timeout
behavior remain unchanged; zero is truthy in Ruby. The method's return contract
and stop timeout errors remain unchanged.

Changing the interactive caller to omit nil would apply the default 900-second
timeout and allow the launcher to return while QEMU remains running. Replacing
the helper with an indefinitely blocking reaper.join would delay recorded
kernel-failure propagation while a guest/reaper remains alive. The submitted
two-line fix preserves both intended behaviors with minimal scope.

The tests cover repeated nil-timeout polling and kernel-failure interruption
with finite and nil timeouts. The additional review harness confirms real thread
completion and a finite deadline: [head log](reproduce-head.log).

Qualification: interactive machines already bypass captured-console scanning.
This change preserves propagation of recorded failures; it does not introduce
kernel-signature detection in interactive consoles. This is pre-existing
behavior and does not require a fix in this PR.

## History, compatibility and packaging

The complete series is one coherent commit containing the fix and supporting
regression tests. There are no superseded approaches, follow-up commits or
obsolete compatibility paths. **No migrations**; migration provenance is
inapplicable. No persisted formats, schema, protocol, CLI or Nix module
contracts change. No coordinated node update or rollout ordering is needed.
Rolling back restores the bug without creating an incompatible state format.

Nix's source-gem override builds OSVM from this checkout, so the launcher gets
the change without a gem metadata update. The representative locally available
vpsAdmin consumer pin contains the faulty helper; its finite-stop consumer
remains compatible when the dependency is updated. This review does not change
any consumer pins or claim fleet adoption.

## Verification and limits

- Base-to-head `git diff --check` and changed Ruby syntax checks passed.
- Parent failure and head success reproduced without starting a VM.
- First declared osvm-shell run failed before examples because the shared
  base64 installation had an empty library directory. A session-owned bundle
  avoids that cache. Fresh installation then found missing libffi headers in
  the osvm-only shell; the repository's libosctl shell supplies them. Both
  failures and the corrected environment are recorded in [state](state.md).
- Final local RSpec result: **120 examples, 0 failures**, exit 0 in 21 seconds.
  Command from osvm cwd: `nix develop ..#libosctl --command bash
  /home/aither/workspace/ai/vpsfree.cz/work/2026-10-05-review-pull-request-premise/verify-osvm.sh`.
  It uses the same repository's pinned Ruby/dependency environment, an isolated
  bundle, local source and generated libosctl native output. See
  [final RSpec log](osvm-rspec-final.log).
- GitHub RSpec, CI and RuboCop runs for the exact head have `action_required`;
  RSpec run has no jobs. No workflow approval or rerun was performed.
- This review did not independently repeat a packaged `make qemu` boot. The PR
  author's report of reaching the guest console remains author-supplied
  evidence; local verification isolates the wait contract and tests OSVM.

The initial review made no source changes or external mutations. The user then
explicitly requested direct fast-forward integration into the default branch,
without GitHub PR merging. Current staging had advanced only flake.lock, so the
fix was cleanly rebased to `f85e7ae1f9599c0f4600df2b95e8873d7aca16e5`;
[range-diff](integration-range-diff.txt) proves the patch unchanged. All 120 OSVM
examples passed again on the new head. Direct SSH push fast-forwarded staging
from `848cf96cd62bf65e3ba97855e58fddee7106ec2f` to that head. New GitHub RSpec
and RuboCop checks passed; the separate OS/binary-cache build remains queued.
Conclusions are recorded in [state](state.md). No deployment occurred.
The session and retained review worktrees remain available for follow-up.
