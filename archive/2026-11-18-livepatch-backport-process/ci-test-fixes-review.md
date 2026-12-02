# Staging CI test fixes: final review packet

Status: implementation and quick checks complete; independent review pending.
Owner: implementer1. Root owns acceptance, review assignment, tracking and any
publication/integration. No VM, full CI, rerun, push or merge was performed.

## Scope and exact revisions

Accepted brief: `design.md:11061–11204`, SHA256
`8d90549767d7482f771b023888c30d7cbd985752fc7331bf8c9a49fe0c14f21d`.
The ordinary initiative records are `plan.md` and `state.md` beside this packet.
Session/current and retained implementer1 workspace-write access were verified.

- Repository: `git@github.com:vpsfreecz/vpsadminos.git`; target: `staging`.
- Registered worktree: `vpsadminos-ci-test-fixes` at
  `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-18-livepatch-backport-process/vpsadminos-ci-test-fixes`.
- Branch: `2026-11-28-livepatch-ci-test-fixes`.
- Fresh fetched and SSH-verified staging base:
  `f4e72b9cbea077fce7cc0bd5d060a3d1374c6a6d`.
- Base tree: `38f6e32e89d7a067c224922525d58fa82eebab7d`.
- Final head: `ed342c5cb4df8e087c3de2665bc866303e8630a3`.
- Final tree: `763f91cd5733e81dd8b471f72c48fa1461e9214c`.
- Exact explicit base/head comparison captured successfully. Index/worktree clean.
- Final diff: two files, 11 insertions and 9 deletions.

The complete base-to-head series, in order, is:

1. `151b8d43e5520f0953b4e00765b313148ab1ee55` —
   `tests/prometheus: check livepatch samples on empty stacks`.
   Only `tests/suite/prometheus/exporters.nix`, +6/-6. Tree:
   `d18efb3d52025d0b1eb95fad5b9ad89535606aab`.
2. `ed342c5cb4df8e087c3de2665bc866303e8630a3` —
   `tests/rtnl-watchdog: allow lean guard cleanup to finish`.
   Only `tests/suite/rtnl-watchdog/test.rb`, +5/-3.

Exact commit messages:

```text
tests/prometheus: check livepatch samples on empty stacks

The exporter registers livepatch metrics even without a selected stack,
so their HELP and TYPE declarations remain in a valid empty scrape.
Use the existing sample lookup for absence assertions while retaining
all selected-stack values and isolated-exporter checks.
```

```text
tests/rtnl-watchdog: allow lean guard cleanup to finish

CI reached cleanup after 169.5 seconds of successful setup, measurement
and guarded actions, leaving too little of the 180-second outer budget.
Raise that budget to 240 seconds to include observed info-call latency,
the existing deletion allowance and shell reserve with a finite margin.
Keep every inner deadline, identity guard and unknown-effects refusal.
```

These independently reversible fixes intentionally remain separate. No obsolete
approaches, fixups, repeated input/pin/generated-update streams or compatibility
paths remain. There are no migrations or persisted-format changes, hence no
migration merge/release/deployment/external-use lineage to preserve. Already
merged history and the published batch branch were not modified.

## Behavior and acceptance

The exporter empty-stack branch now uses the existing `find_metric_line` to
require absence of required/loaded/transition samples and livepatch-component
monitoring-success samples. HELP/TYPE declarations are allowed. The existing
nonempty branch, fake fixture assertions/exclusion, PID parser, namespace and
monitor-digest checks, cleanup and production collector are unchanged. No new
parser or abstraction was introduced.

The watchdog changes only the lean-guard outer timeout from 180 to 240 seconds
and its rationale comment. Removing comments from both revisions and reversing
that one timeout change makes their executable text byte-identical. Every assertion/refusal,
inner runtime source/deadline, both measured windows, guarded identities,
sentinels, result/current-journal check, unknown-effects handling and case 9
refusal remain unchanged. No runner, daemon, watchdog, sampler, kernel, batch,
producer, load or concurrency changes were made.

Reverting either commit restores its prior test behavior. No production
deployment or mixed-version ordering is required by these test-only changes.
The budget does not prove all guest operations have internal bounds: cleanup's
initial info call still has no separate timeout. If 240 seconds also expires,
the accepted design requires phase-journal diagnosis rather than another
budget increase. These checks do not certify VM completion.

## Quick verification and retained evidence

Tool paths were resolved from the repository's declared default devShell. Used
the existing Ruby 3.4.12 at
`/nix/store/gwf0a88s0h4jnb91h5mviyb1nxvi1431-ruby-3.4.12/bin/ruby` and nixfmt
1.5.0 at `/nix/store/y7dzw78kc9rcr53j9zzsjw3imljn4ax4-nixfmt-1.5.0/bin/nixfmt`.

Exporter rendering command, run from the new worktree:

```sh
nix eval --impure --raw --expr 'let f = builtins.getFlake (toString ./.); t = import ./tests/suite/prometheus/exporters.nix { pkgs = f.inputs.nixpkgs.outPath; }; in t.config.testScripts.kernel_protection.script'
```

The full rendered script passed `ruby -c`. It is retained at
`/tmp/livepatch-ci-test-fixes.ae999X/kernel-protection.rb`, SHA256
`255fddc048fb70ab06f4acb562355d0eeb2c299ac353946f0357b5ec873a0a69`.
An inline RSpec-expectations matrix evaluated the actual rendered helper prefix
before `require 'json'`; it did not reproduce the parser or add a persistent
harness. All 5 positive and 25 refusal cases passed:

- Retained first successful primary scrape accepts empty selection; retained
  declarations alone and BPF monitoring success also pass.
- Retained isolated scrape has fake required=1, loaded=0, transition=0 and
  livepatch monitoring success=1, with exactly one fake required sample.
- Each injected required/loaded/transition sample is refused for empty
  selection, with labelled/unlabelled forms and zero/nonzero values.
- Livepatch monitoring success at zero/nonzero values, including an extra
  label before component, is refused; the isolated fixture is not empty.
- A selected-stack fixture derived from the retained isolated scrape with
  loaded=1 passes; missing or wrong-valued samples for each of the three
  stack metrics and monitoring success are refused.

Primary/isolated scrape sizes: 11,535/23,116 bytes. Source: first successful
exact `curl -sSf http://127.0.0.1:9101/metrics` and `:9102/metrics` blocks in
`/tmp/livepatch-batch-ci.ZsD547/os-test-prometheus__exporters-f3b2030a/machine-shell.log`.
Its SHA256 is `b7c9e5ab331fc7ac56b9791df72506b641fab1ef027551659bf82c8629806d74`;
the paired test-runner log SHA256 is
`8af692b23db76abd5fa4930d1272a85d37169dfe3839ec7b224b50d99c9b44e9`.

`nixfmt --check tests/suite/prometheus/exporters.nix`,
`nix-instantiate --parse tests/suite/prometheus/exporters.nix`, and
`git diff --check` passed. Commit 1's normal Nixfmt, KernelEntryCorrectness
and commit-message hooks passed.

Watchdog `ruby -c tests/suite/rtnl-watchdog/test.rb` passed. Inline source
assertions verified the exact single executable change, unchanged protected
runtime/shell files, final-result/journal assertions and case 9 refusal.
Actual shell reserve is 5 seconds plus 2 seconds. Parsing the retained phase
journal measured cleanup beginning at 169.531 seconds and the slowest completed
`ct show` spawned-to-return duration as 9.211 seconds. With the 30-second
deletion allowance and seven-second reserve this is 215.742 seconds, leaving
24.258 seconds within 240. The source comment conservatively rounds the
observed info-call latency upward to 9.3 seconds.

Watchdog source log:
`/tmp/livepatch-batch-ci.ZsD547/os-test-rtnl-watchdog-03a6edae/test-runner.log`,
SHA256 `d64cb010ba8b7b2d2d1bfe5b4fddc3db66950f1ee0252a83cd847ce78dfb5c10`.
Paired machine-shell log SHA256:
`497785071ba6d55f0193a30ea8d05aefdb2c90e945f1374b5e4f29d6f41d8d11`.

Commit 2's normal RuboCop, KernelEntryCorrectness and commit-message hooks
passed. Initial hook attempts exposed incomplete ambient gem dependencies;
the complete pre-existing same-session repository `.gems` environment in
`vpsadminos-infrastructure` supplied RuboCop 1.75.8 and Overcommit 0.76.0.
That dependency directory was only read. No hooks were disabled or bypassed,
and no application/hook configuration was changed. Final full-range whitespace
check passed; maximum commit-message line width is 71.

## Review routing and documentation inventory

Proposed risk: low, localized/reversible test corrections with no production,
persisted-state, public-interface or deployment behavior changes. Applicable
lanes: general plus architecture/repetition because handwritten test logic
changed. Root must explicitly assign the independent reviewer and confirm
eligibility. The freshly read retained candidate is reviewer0, purpose review,
ready/read-only, model `gpt-daybreak-blue-latest`, effort `xhigh`; no assignment
or model/roster change was performed by implementer1.

The reviewer should inspect the complete two-commit range and final diff, exact
sample-aware empty-stack contract, preserved fake/nonempty/isolation checks,
finite outer budget and unchanged inner refusals. Please conclude independently
on history consolidation, no repeated update streams and no migrations.

| Topic | Reader/class | Authoritative home | Evidence/fidelity |
| --- | --- | --- | --- |
| Empty-stack sample assertions | Test maintainers; test reference | `tests/suite/prometheus/exporters.nix` | Actual rendered helper and retained scrapes above; existing helper reused |
| Composite watchdog budget and limit | Test maintainers; source rationale | `tests/suite/rtnl-watchdog/test.rb` comment | Retained phase timing, actual shell reserve, unchanged runtime source |
| Individual CI diagnosis and acceptance boundary | Session participants; individual execution | `design.md:11061–11204` and this packet | Original failed run remains bound to its original head; no rerun or relabelling |

No separate project documentation update was useful for these two narrow test
fixes. Lasting budget rationale remains beside the owning timeout; no reference,
operations, upgrade instructions or recovery paths were moved or retired.

Session URL:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-18-livepatch-backport-process/
