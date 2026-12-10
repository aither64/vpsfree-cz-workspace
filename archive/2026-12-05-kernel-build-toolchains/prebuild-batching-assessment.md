# Static-budget prebuild batching: completed owner package

Current status: committed and quick checks passed; ready for lead acceptance and
independent final review. No long preparation/112-test CI, publication or
integration has run. The old adaptive checkpoint below is rejected historical
evidence; it is not the product implementation.

Fresh SSH staging base `281e8cf0263119590c931325f65b04a5ac1ebe5f` (tree `c9d63b7200de170ec30ff845e9ff552a1778e842`),
final head `85bf18803a4a813945936f8eb0be73b65b8ecff9` (tree `63cbb350c2b3fabdb31b75969a41d1db1d14d0fb`). New registered branch
`2026-12-05-test-runner-prebuild-batching` at `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-05-kernel-build-toolchains/vpsadminos-prebuild-batching`. Exactly one logical commit,
`test-runner: bound prebuild evaluation by available memory`; no migrations,
superseded committed approaches, repeated dependency updates, pin changes or
kernel/ZFS feature dependencies. Comparison captured through dev-session.

The final implementation uses fresh usable host/cgroup/explicit memory C minus
reserve before every instantiate/realize, without runtime overcommit or mutation
of runtime startup/monotonic state. Hard W=C.div(2048), known W=0 refuses;
remote-only unknown capacity is singleton/max-jobs0. Otherwise the final tail
coalesces iff remaining<=W or remaining-W<=W.div(4). Builder J remains
min(inherited max-jobs,C.div(existing8192MiB/job estimate)), independent of W.
Order stays consecutive:11/10=>11,87/43=>43+44,112/43=>43+43+26.
Both sizing budgets and the up-to25% tail allowance are heuristics, not RSS caps.

Each direct evaluator exits after rooting one manifest .drv. That exact drv is
realized with a separate native client, then its exact slice manifest validates
before the next evaluation. Existing nested GcRoot scopes hold every successful
manifest through all later slices and runtime cleanup. Full exact configs union
yields once to unchanged Executor. Direct-client status/cancellation machinery
is byte-identical to base. No GNU time, wrapper/group extension, new estimator
flag, scheduler, retry/bisection, root framework, package/devshell/gem/workflow
change remains.

Scope is exactly3 production Ruby files,5 existing spec files and2 owning docs;
10files,551insertions,77deletions. Source hashes and exact final identities are
in `prebuild-batching-result.json`. Worktree clean/index empty aftercommit.
The kernel/ZFS feature worktree and lead-owned persistentVM/Pry46087 were not
written or accessed by this package. All owned command/fixture sessions joined.

Quick checks from the isolated worktree:

- `nix develop .#test-runner --command bundle exec rspec -I test-runner/spec test-runner/spec/test_runner/prebuild_spec.rb test-runner/spec/test_runner/nix_cli_spec.rb test-runner/spec/test_runner/resource_pool_spec.rb test-runner/spec/test_runner/prebuild_nix_spec.rb test-runner/spec/test_runner/cli/command_spec.rb`:99examples/0failures/31.31s beforetail.
- `nix develop .#test-runner --command bundle exec rspec -I test-runner/spec test-runner/spec/test_runner/prebuild_spec.rb`:40examples/0failures/0.5761s finaltail.
- `nix develop .#test-runner --command env TMPDIR=/tmp bundle exec rspec -I test-runner/spec --format progress test-runner/spec`:412examples/0failures/114.27s, seed18476, finalsource. Prior402-suite result is retained; newtail scope justified finalrun.
- Production Ruby syntax and `git diff --check`:PASS. RuboCop final mandatoryhook PASS.
- `nix develop --command git commit -F /tmp/prebuild-batching-commit-24zn3tjl.txt`:exit0; KernelEntryCorrectness/RuboCop/precommit passed. Commit-message hooks passed with advisory72column warnings; all message lines meet repository<=80 requirement. No hook bypass/install/edit.

Focused coverage includes fresh capacity without runtime-state mutation, widths
and changed capacity, finalthreshold/smallW/unknown/low/remote rules, independent
builderjobs/unchangedcores, argument/template identities and duplicate scripts,
ordered full union, exact root and stage sequencing, first/later failures and
cancellation, no Executor/freshdisk before validation, malformed manifestIDs,
explicit137 versus SIGKILL and INT/TERM/HUP/direct reaping race. The tiny native
Nix fixture compares sliced/unsliced JSON identities and contexts and actually
roots/instantiates/realizes only its writeText manifests. No VM/kernel workload.

Documentation routing/fidelity: preparation behavior and resource/failure limits
for test operators belong in existing `docs/os/testing.md` preparation section;
CLI estimate usage belongs in `test-runner/man/man1/test-runner.1.md`. Both
preserve opt-in/no-prebuild/debug/runtime semantics, root lifetime and failure
classification, and explain separate evaluator/builder sizing and boundedtail.
They describe supported runner behavior without session chronology. This record
owns incident/rejection/history/execution evidence; no overview/README addition
or operational deployment guide is needed for this internal compatible change.

Review packet: complete base-to-head series is the single head above. Suggested
lanes are general, architecture/repetition, scope/proportionality, and risk/
compatibility for host build/root lifetime. Owner is test-runner Prebuild/NixCli/
ResourcePool; consumers are existing CLI --prebuild and registered/template
suite exports via unchanged evaluate-tests. Public flags/config schemas and
normal/debug/retry/VM paths are unchanged. Existing old runners stay unchanged;
no coordinated node upgrade or persisted migration/rollback conversion exists.
Lead owns independent review and any subsequent larger variable-resource
preparation, publication and user-authorized staging integration. This local
suite cannot certify112-test memory peak or guarantee heterogeneous slices.

## Rejected GNU-time draft checkpoint (historical)

# Adaptive prebuild ownership checkpoint

Status: stopped at the accepted hard gate, pending lead/design disposition.
No adaptive batching, fallback, package update, commit, push or integration.

Fresh SSH staging base is281e8cf0263119590c931325f65b04a5ac1ebe5f,
treec9d63b7200de170ec30ff845e9ff552a1778e842. New registered branch is
2026-12-05-test-runner-prebuild-batching at worktree
`worktrees/2026-12-05-kernel-build-toolchains/vpsadminos-prebuild-batching`.
The base remains HEAD. This work does not depend on4a384 or its source edits.
Initial worktree checkout succeeded but post-checkout hook trust refused;
verified unchanged .overcommit.yml/.git-hooks bytes against exactbase, signed
existing config, then ordinary registration succeeded without recreating branch.

The draft is confined to NixCli and its existing spec. Selected pinned GNU time
is `/nix/store/0vj7cslbbyr102j1pril990w7v3v45z4-time-1.10/bin/time`.
Declared-shell dependency setup succeeded. Its existing libosctl native
extension was compiled by the repository's extconf/make pattern for specs;
no native API/source was added. Ambient attempts were missing gli, then the
declared shell required the existing libosctl/native build; those were setup
failures before examples, not product failures.

Focused command:

```sh
env TEST_RUNNER_GNU_TIME=/nix/store/0vj7cslbbyr102j1pril990w7v3v45z4-time-1.10/bin/time nix develop .#test-runner --command bundle exec rspec -I test-runner/spec test-runner/spec/test_runner/nix_cli_spec.rb
```

Result:18examples,0failures,6.83s, seed34595. Tiny owned fixtures cover normal
success/nonzero, explicit137 versus SIGKILL native diagnostics, INT/TERM/HUP,
delayed termination, ignoredTERM followed by ownedKILL, wrapper/evaluator/group
absence, direct-child reaping and cancellation afterwait2. No VM or Nix
workload was launched by these fixtures. All command sessions and fixture
processes joined. This test evidence does not certify adaptive/metric-validation
logic, which has not been implemented beyond the draft interface.

The exact blocking contract is the failure path of a bounded owned-group
quiescence check. If its bound ends before group absence, raising would unwind
`Prebuild`'s existing `GcRoot#open`; that method unconditionally removes its
root in ensure. There is no existing retain-on-unknown-effects interface.
Therefore the accepted requirement that roots stay held until owned work has
joined is not covered on this path. No actual current group is unresolved;
ordinary fixtures all quiesced. This is a production ownership/error boundary.
Unbounded waiting, a subreaper/supervisor or new root-retention/lifecycle
mechanism is outside this package. The2048MiB heuristic fallback was not selected.
The owner returned this precise gap to lead rather than broaden machinery.

Kernel/ZFS worktree, persistentVM/Pry46087, its processes/disks/roots and all
historic evidence/clocks/D1 remain untouched. No full runner/112-test CI suite
or commit hooks have run because the hard gate stopped implementation first.
No migration or history rewrite exists; there is no new commit yet.

Draft source hashes:

- `test-runner/lib/test-runner/nix_cli.rb`: `523dfd10cc9c4476920e481b2e531a9f46caf090c6d6186db1e0952217d5567c`
- `test-runner/spec/test_runner/nix_cli_spec.rb`: `c2208fa49d46133702be685017bc7d438d92b64d203ce60b670563a38f711f6a`

https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-05-kernel-build-toolchains/

## Final review advisory A1: message-only completion

Lead reported mandatory final review has no Blocking or Important findings.
A1 requested one truthful coverage sentence, added through ordinary hooked
`git commit --amend -F /tmp/prebuild-batching-message-amend-0rjvceeq.txt`.
The amended head is85bf18803a4a813945936f8eb0be73b65b8ecff9; parent remains
281e8cf0263119590c931325f65b04a5ac1ebe5f. Its tree63cbb350c2b3fabdb31b75969a41d1db1d14d0fb
is exactly the reviewed df6e2c4 tree. No source/index content changed, tests
were not rerun and reviewer explicitly requires no code-review rerun.
KernelEntryCorrectness/RuboCop/precommit hooks passed. Commit-message hooks
passed with one advisory72column warning; all lines are<=80. Worktree clean,
index empty, comparison recaptured for the amended head. No push/integration/CI
or guest command. Complete amend output isprebuild-batching-message-amend.log.
## 2026-12-07 staging refresh: local complete, publication held for review

This supplements the accepted standalone implementation, final review and A1
message-only completion above. It does not import the pinned-kernel feature.
Old reviewed base `281e8cf0263119590c931325f65b04a5ac1ebe5f` and published
head `85bf18803a4a813945936f8eb0be73b65b8ecff9` are retained. Lead's fresh
staging observation and an I4 SSH `git ls-remote --heads origin` read agree:
staging `5464ed3bc5265d48bf3879ec674e34c150c66f13`, feature still exact old85bf.
No remote ref was changed by this package.

The registered prebuild worktree now has one local commit
`ed4f459dc967f0f40bbab1b869bc88f831c4ab9b` on that exact new base; final tree
`d1b3f3e16f9e4e8ebcfe47d35c2ac92a2d912bcb`. The exact original author/date,
complete message including A1 sentence, ten-path binary patch and per-file raw
old/new blob/mode diff match old85bf. Ordered stable patch IDs are both
`803606048756b22a76607eb94b898055aa084100`. Native range-diff is:

```text
1: 85bf18803 = 1: ed4f459dc test-runner: bound prebuild evaluation by available memory
```

`git merge-tree --write-tree --merge-base=281e8cf... 5464ed3... 85bf188...`
reconstructed exactly the final tree. Full patch remains 10 files, +551/-77,
one logical commit, no migrations or repeated update streams. Base advancement
contains only the independently added kernel/catalogue/test-registration paths
from 3bee5e339 and 5464ed3bc. None overlaps the ten patch paths. In particular,
`tests/all-tests.nix` changes real CI selection, so old-head successful workflows
are not new-head workload evidence.

The manual schema-1 evidence is
`/tmp/prebuild-staging-refresh-20261207/equivalence.json`, with exact ranges,
reconstructed tree, ordered patch IDs, per-file equality and original review
provenance. **It is not an accepted certificate.** Read-only inspection of
installed `workspace-integration-certification.rb` found its authoritative rule
refuses substantive incoming paths unless entire final trees are identical.
The runtime helper was not invoked or bypassed. The lead explicitly requires a
bounded affected-baseline final review by the same reviewer0 before publication;
the exact prebuild patch may be unchanged while baseline compatibility needs
that separate judgment. Restriction source excerpt/hash is retained in the
same temporary evidence directory.

### Exact refresh and hook commands / routine setup failures

A dated exact recovery ref was created before rebase:
`refs/backup/2026-12-05-kernel-build-toolchains/2026-12-07-prebuild-published-85bf18803a4a`.
The ordinary `git rebase --onto 5464ed3bc5265d48bf3879ec674e34c150c66f13
281e8cf0263119590c931325f65b04a5ac1ebe5f` stopped before commit creation because
committer identity was absent from the declared environment. The exact retained
rebase HEAD/index/orig-head/onto state and absence of conflicts were verified;
process-local original committer identity and original author/date were supplied,
with no Git configuration mutation. `rebase --continue` required committing its
already-staged exact patch, so ordinary `git commit -F exact-original-message`
was used and the original rebase finalized with `git rebase --continue`.

Initial hook environment attempts failed before creating a commit: the runner
shell lacks the hook's Python; a projected cache path was unusable; ambient
RubyGems then selected RuboCop1.87 instead of repository-installed1.75.8.
Repository GEM_HOME/GEM_PATH plus declared Ruby excluded ambient gems and used
a task-local RuboCop cache. No source, hook, gem install or profile/config change
was made. Final hooked commit session72475 exited0; KernelEntryCorrectness,
RuboCop1.75.8 and all commit-msg hooks pass (one advisory72-column warning,
all message lines<=80). Exact binary/raw patch equality was rechecked after hooks.
The initial offline max-jobs0 `print-dev-env .#test-runner` could not materialize
its shell environment; the authorized routine preparation then materialized only
`/nix/store/7b8ws300ws1zf7mdjzsl61aq5jbp0v9a-test-runner-env.drv` in1.451s.
No application/kernel/VM or112-test build was run. Retained shell exports and
already-installed gems were used without executing shellHook or installing gems.

### Refreshed quick checks and scoped full-suite reuse

At exact ed4f459dc, the affected five-spec command is the same existing RSpec
route as above. It ran109 examples:104 passed; the five native Nix examples
failed only on `/homeless-shelter/.cache/nix` because a build-time HOME export
had been imported into the launcher. Login HOME was then preserved, with only
needed declared tool exports, and only the five affected examples rerun:

```text
bundle exec rspec -I test-runner/spec test-runner/spec/test_runner/prebuild_nix_spec.rb
5 examples, 0 failures; 26.58s RSpec / 27.708s outer command; seed65107
```

No product bytes changed between these checks. All109 affected examples have
passing coverage across the original104 and corrected native5; this is not
represented as one green109 command. Both the failed and corrected command logs
and receipts are retained. Final diffcheck passes; RuboCop ran through mandatory
hooks on all affected Ruby files. No tests were removed or skipped.

The full412-example result remains old-head evidence reused for unchanged scope,
not a newly run suite. Exact old85bf-to-newed4 bytes are equal for entire
`test-runner/`, `osvm/`, `libosctl/`, Gemfiles/locks, flake/lock, dev-shells,
applicable package definitions, Overcommit hooks and RuboCop configs. The same
worktree installed gems/declared Ruby and native libosctl.so SHA are preserved.
These facts support scoped full-suite reuse; the reviewer decides adequacy.
`verification-reuse.json` records that boundary. Actual kernel/CI selection is
not equivalent because new-base registration changed, and new-head CI remains
unrun/unpublished pending review.

All refresh commands/cells and tiny native fixtures are terminal/joined, no
uncertain effects. Working tree/index are clean. The pinned-kernel worktree,
persistent runner/QEMU/virtiofs files/processes, old D1 clocks/roots and earlier
refs were excluded from all operations. No source semantic edits, kernel-feature
ref change, default mutation, push,112-test local build, VM, D1, deployment,
cleanup or lifecycle action occurred. Comparison capture twice refused a busy
session writer without mutation; exact command/base/head remains pending rather
than an automatic retry loop. Lead can sequence that short ordinary operation.

The package is ready for the lead's same-reviewer0 affected-baseline turn. All
publication/workflow-discovery actions are parked until there are no unresolved
Blocking/Important findings. Any later push must use only the exact old85bf
feature lease and freshly verify staging5464/new feature; no staging push is
allocated. Old CI successes remain bound to85bf. Timestamped preflight/command
receipts, complete outputs and file hashes are under
`/tmp/prebuild-staging-refresh-20261207`; filesystem mtimes are labeled as such,
not invented command-start times.
## Refreshed baseline review accepted; feature published

Lead reports the same reviewer0 completed the refreshed exact ed4f459dc
four-lane baseline/patch-equivalence/history/compatibility review with no
Blocking, Important or Advisory findings. Original prebuild conclusions are
retained through that explicit new review. This is not an installed certificate
acceptance. The reviewer accepted the precise quick-check record: first five-spec
command109 examples had104pass/5native environment failures, then only native5
reran/pass; no single green109 command is claimed. Original412 suite remains
old-head evidence reused within the stated unchanged scope.

The authorized exact comparison-capture retry after review again refused the
busy session writer, exit1/no mutation; no loop or bypass. The same exact
base5464/headed4 capture remains the sole coordination deliverable pending.

Publication succeeded once over canonical SSH with active executable hooks and
no bypass. A prior preparation attempt stopped at `ls-remote` because the retained
hook PATH lacked SSH; it never invoked push. Adding only the ordinary installed
SSH directory to the process PATH fixed transport. Immediately before the one
actual push, the authoritative remote read proved staging still5464 and feature
still85bf. Actual command:

```text
git push --force-with-lease=refs/heads/2026-12-05-test-runner-prebuild-batching:85bf18803a4a813945936f8eb0be73b65b8ecff9 git@github.com:vpsfreecz/vpsadminos.git ed4f459dc967f0f40bbab1b869bc88f831c4ab9b:refs/heads/2026-12-05-test-runner-prebuild-batching
```

Exit0,2.887s; started2026-12-07T04:21:55.938388Z and complete/readback
2026-12-07T04:22:02.173285Z. Remote feature is exacted4f459dc and staging
remains5464ed3. Local HEAD/tree, all2730tracked bytes/kinds/modes, rawindex,
logicalflags/stage/status, nativeextension and pinned-kernel feature ref4a384
match before/after. Trackedtree/index/statusclean. Nativepushsession92677exit0;
allownedcommandcells/childrenjoined, no uncertainmutation. Receipt
`/tmp/prebuild-staging-refresh-20261207/publication-receipt.json` and exact
before/afterref reads/fullpushlog retain evidence.

One bounded exact-head workflow discovery at2026-12-07T04:22:26.526156Z
returned these attempt1 runs, all `in_progress` at that read:

| Workflow | ID | Run |
| --- | --- | --- |
| Main CI |162100852|47748767821|
| Qualification |418457006|47748767830|
| RSpec |256961877|47748767781|
| RuboCop |163773839|47748767824|

All bind fullhead `ed4f459dc967f0f40bbab1b869bc88f831c4ab9b`. Evidence is
`workflow-discovery.json` beside the publication receipt. No outcome polling,
logs/artifacts, rerun/cancel, kernel-entry dispatch or integration occurred.
Lead owns runtime-ci observer registration and outcomes. Old85bf green runs
remain old-head proof, not results for this head. Staging/default, persistent
VM/processes/files, D1 clocks/roots and kernelfeature remain unchanged. No
cleanup/lifecycle action is authorized or taken.
