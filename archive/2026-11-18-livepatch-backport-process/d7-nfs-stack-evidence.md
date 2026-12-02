# D7 inherited NFS stack qualification evidence

Date: 2026-11-18

## Scope and result

- Repository: `vpsfreecz/vpsadminos`
- Design authority SHA-256:
  `712116d17a6111f2d20c1a5c1b75afa59aa165187dab9e205f0e85108f7ba102`
- Exact parent: `fdae607f72c1803ae565116ad8c753948174d91e`
- Local D7 commit:
  `d0633e1923e1702f211023ea5149b8e1f18bd818`
- Remote feature head at handoff:
  `f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`
- D7 is intentionally local and unpushed until the D5 catalog is coherent.

The commit changes only the existing `.1` NFS qualification helper, its
validator and the focused generic-safety cases:

| Path | SHA-256 |
| --- | --- |
| `os/livepatches/batches/6.12.113/1/qualification/helpers/nfs-sysfs-client-lifetime.nix` | `45f419442d572edaa7c05e2bb96ed7eceac42ed71b4c9f655c1f13e91b21e259` |
| `os/livepatches/batches/6.12.113/1/qualification/validators/nfs-sysfs-client-lifetime.sh` | `fadf2f76bf5cc781d26152f8113b1bd8df5450d08e2600323ac4655e31a47e59` |
| `tools/livepatch/tests/generic-safety.sh` | `4bf35988feb7d8a6ac1742e2c37ca0a9e5830dc800ca038ed42a52836029a85f` |

The helper now consumes the complete supplied contiguous member set. It
validates every captured artifact, loads root-to-tip with full convergence,
and disables and removes tip-first through the existing completed-disable
boundary. The validator binds the emitted member/tip/forward/reverse evidence
to the exact plan and capture without a one-member or global ten-row golden.
The one-member path retains the same workload, integrity, fresh-mount,
quiescence and fatal-noise semantics.

## Exact focused source mapping

The focused fixture is
`/nix/store/gxgixfc7fq7ax9dzk7jvxyy3yi7jpbrx-d7-nfs-focused-fixture`.
It was built without a kernel or livepatch producer derivation. Its inputs map
to the checked source as follows:

- `nfs-oracle.rb` is the oracle text rendered from the changed helper. Its
  SHA-256 is
  `ac8bcd92abd2cc89aa96278b723e4bb5c963f8f58eedb8658573630ec706ac9c`;
  the identical standalone store source is
  `/nix/store/ip56yi2j2a6i346j14c47xdccqh79gw0-d7-nfs-oracle.rb`, derived by
  `/nix/store/irkgk7di104xzq16cx4qdmsv51vkhsjz-d7-nfs-oracle.rb.drv`.
- The changed validator is passed directly from the working tree, so the
  tested bytes are the final `fadf2f76...` source above.
- The changed `generic-safety.sh` is the invoked test driver, so the tested
  bytes are the final `4bf35988...` source above.
- `plan.json` SHA-256
  `7280df6c0a99303a72c273de78fb80f0023f7187217383a9e71a526bff16facc`
  is a one-member plan produced through the actual planner contract. The
  test driver derives a structurally consistent two-member plan from it; it
  does not use a fixed row count.
- `capture.json` SHA-256
  `308dfac390189cd4187a050ef408ca19d11f043e4439e801c694461162625089`
  carries synthetic immutable artifact identities. The test derives the
  matching second identity and the missing, extra and reordered cases from
  it. This is contract evidence, not an artifact-closure claim.
- `bin/livepatch-generic-workload` SHA-256
  `932b3abf3568daca08ee9b055204ad881e56a7fda52ad3e46358ef571e5ef66b`
  is rendered from the unchanged actual generic workload source.
- `profile-config.json` SHA-256
  `2a8794e029dbbd5c443f572515d5b53654cba9ea9e8b01c420c73fd61a54c5ec`
  supplies the Nix-store profile binding used by the handoff matrix.
- The generic validator, result verifier, generic template, workload source
  and profile runner are passed directly from the same actual worktree.

## Focused command and result

The successful actual-source command used the pinned clean-B4 toolchain:

```sh
nix develop 'git+file:///home/aither/workspace/ai/vpsfree.cz/repos/vpsadminos.git?rev=f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c' --command bash /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-18-livepatch-backport-process/vpsadminos/tools/livepatch/tests/generic-safety.sh /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-18-livepatch-backport-process/vpsadminos/tools/livepatch/validate-generic-result.sh /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-18-livepatch-backport-process/vpsadminos/tools/livepatch/verify.sh ruby /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-18-livepatch-backport-process/vpsadminos/tests/suite/kernel/livepatch-set.nix /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-18-livepatch-backport-process/vpsadminos/os/livepatches/batches/6.12.113/1/qualification/validators/nfs-sysfs-client-lifetime.sh /nix/store/gxgixfc7fq7ax9dzk7jvxyy3yi7jpbrx-d7-nfs-focused-fixture/nfs-oracle.rb /nix/store/gxgixfc7fq7ax9dzk7jvxyy3yi7jpbrx-d7-nfs-focused-fixture/plan.json /nix/store/gxgixfc7fq7ax9dzk7jvxyy3yi7jpbrx-d7-nfs-focused-fixture/capture.json python3 /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-18-livepatch-backport-process/vpsadminos/tests/suite/kernel/livepatch-set/workload.nix /nix/store/gxgixfc7fq7ax9dzk7jvxyy3yi7jpbrx-d7-nfs-focused-fixture/bin/livepatch-generic-workload /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-18-livepatch-backport-process/vpsadminos/tools/livepatch/run-profile.sh /nix/store/gxgixfc7fq7ax9dzk7jvxyy3yi7jpbrx-d7-nfs-focused-fixture/profile-config.json
```

It exited 0. The focused output confirmed:

- generic capture, workload initialization/CLI, aging and validator matrices;
- one- and two-member NFS root-to-tip load and convergence, then tip-first
  completed-disable/removal and predecessor-release observations;
- one- and two-member NFS capture relation and validator acceptance;
- refusal of missing or mismatched target fields, release mismatches, missing,
  extra or reordered captures, marker identity/member/tip/reverse mismatches,
  wrong row/platform and malformed marker input; and
- successful profile result handoff, including the expected refusal of a
  semantic log outside the state directory.

An earlier invocation used a relative profile-runner path. It completed every
D7 NFS matrix, then failed after the driver changed directory for the profile
handoff. The absolute-path command above reran the complete driver and passed;
only that successful rerun is acceptance evidence.

Additional bounded checks passed:

- `bash -n` on the validator and focused shell test;
- `nix-instantiate --parse` and pinned `nixfmt --check` on the helper;
- `ruby -c` on the rendered oracle;
- `jq empty` on the plan, capture and profile fixture inputs;
- `git diff --check` before staging; and
- pinned repository hooks: RuboCop and Nixfmt before commit, then Nixfmt,
  TextWidth, SingleLineSubject and TrailingPeriod on the final commit.

## Producer invariance and remaining gates

D7 did not change `.1` `default.nix`, fixes, patches, series, descriptor,
module name, target, native pin or any producer input. The exact commit path
inventory is therefore the bounded same-input invariance proof: given the same
target, configuration, compiler/toolchain and producer inputs, D7 supplies no
new input that can rename or alter the `.1` module. No producer was built, so
this is not a fresh artifact-equality or closure claim. An unexpected `.1`
producer rebuild during coherent D5 evaluation must stop for input/cache
diagnosis.

The published `cf062322` receipt remains evidence only for its exact historical
one-member artifact and input tuple. It is not transferred to a new `.1`
artifact or to the `.1` + `.2` stack. D5 must capture the current exact members
and bind module name, module/input/manifest/inspection/closure hashes, target,
vermagic, source revision, flake lock and audit metadata before the campaign.

The named pending D5 gates are:

1. same-input `.1` artifact proof for the coherent current candidate, including
   the exact identity fields above and diagnosis of any unexpected rebuild;
2. `nix build .#checks.x86_64-linux.livepatch-qualification` after
   catalog/series/qualification assembly and committed D7, before final review;
   and
3. the AMD and Intel/KVM VM campaign, which remains the only runtime proof of
   native -> `.1` -> `.2` and `.2` -> `.1` -> native operation with all
   oracles active.

The aggregate was intentionally not run on the incoherent partial catalog.
