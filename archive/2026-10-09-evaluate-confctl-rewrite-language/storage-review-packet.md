# Affected-lane review: real-tier loaded-image storage

Status: committed final affected-lane review requested; quick checks passed. Original full-branch final review is retained in
reviewer-report.md, with direct remediations recorded in review.md/state.md.

The user authorized implementing the measurement-first rewrite experiment.
The completed one-machine replay favors Go, but real local Nix/SSH gates remain
unproved. The first v5 container launch stopped because Podman generated its
hosts file onto a store symlink. The confirmed `--no-hosts` correction preserves
the mount guard. A complete private VFS image import used about 24GB; repeated
imports are an avoidable capacity cost on this shared host.

The accepted bounded design in real-local-tier.md/design.md loads the existing
immutable image once in a new private tuple and runs fresh containers serially.
Only launcher/tests/real-tier README are assigned. The failed AVa9kJ store is
retained untouched. No host store/home/daemon/agent bind, host networking,
rootful fallback, new caps, production operation or cleanup is accepted.

Review the committed final change in the general, architecture/repetition,
scope/proportionality and risk/compatibility lanes under mandatory-change-review.
The reviewer remains reviewer0 with saved Sol/xhigh/read_only settings and must
verify exact session binding before access. This affects retained test state and
its ownership/refusal contract; it is beyond a direct narrow fix to the old
one-import-per-run launcher. Review the final interface, partial failure behavior,
serial exclusion, image identity, capacity inputs/readings, fresh per-run state,
and whether the implementation remains proportional to this concrete test need.

Owning component is confctl's experimental test launcher. Its only discovered
consumer is this session's fresh verification watcher invoking the documented
shell interface; no production package/pin/SDK consumer changes. The image,
Ruby/native binaries and41 immutable behavioral references stay unchanged.
No migrations, release, production deployment or external interface adoption.
The unpublished earlier launcher interface has no supported external consumer.

Before assignment the lead will append exact commit series/base/head/final-diff
artifacts, quick-check evidence, source inventories, affected-file list and
history disposition. Old source/mount failures are retained evidence, not
accepted runtime results. Independent review must precede the next long real
integration/calibration run. Measurements will disclose shared image/page cache,
new container IDs, observer cost and incomplete WAN/full-deploy coverage.

## Final revision and evidence

Base: `cc40679d267165aecfa569128438bb55fe910268`. Head: `4c6e67dc75d0caaff800245d20800103d2231a33`. Worktree is clean.
Complete chronological series:

```text
a57a9bd37827842e21c3e34693449d6eb57b8557 docs: catalogue confctl compatibility contracts
c2cc543a153fb524c2961a0df9f14acee0c5e2e1 tests: characterize installed confctl executables
25ddde9bbd238f2cbcf355b677dfe7725664a160 experiments: add a bounded Go confctl prototype
4c6e67dc75d0caaff800245d20800103d2231a33 Add an isolated real local Nix and SSH measurement tier
```

The first three commits are unchanged from the reconciled final review. All
image packaging and launcher follow-ups are consolidated in the fourth owning
commit; no obsolete launcher interface, fixup commits or repeated pin updates
remain in the series. No migrations, merged/released schemas, production
deployments or external consumers exist. The original full-branch conclusions
and direct-fix proofs remain in reviewer-report.md/review.md. Independently
check the current complete series and final diff, with particular attention to
the fourth commit's new retained ownership boundary.

Full diff: `/tmp/2026-10-09-evaluate-confctl-rewrite-language-storage-review-final.diff`.
Affected delta from the prior committed image:
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-storage-review-affected.diff`.
Affected files: tests/compat/real-local/{run.sh,run_test.py,README.md}.
No image, workload, native protocol or fixture/reference changes.

Quick checks: Bash syntax/Python AST/diff whitespace passed; actual-launcher
stub suite passed all 20 tests in 47.683s using Python3.13.15, log
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-shared-launcher-tests-v9.log` and status0.
Frozen v9 source inventory SHA256:
`7aaeb66a8244da9cec05c4086f4034c4f8854683866c90321dd6b16c6c87f85b`;
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-review-remediation-source-hashes-v9.sha256`.
All160 files verified against the inventory. All41 original observations and
normalizers remain unchanged. Declared default Nix shell commit ran active
Overcommit pre-commit Nixfmt and commit-msg hooks successfully (width advisory
for lines over 72, all lines within repository 80 limit).

Risk: high, because retained local test storage and ownership/refusal state
affect safe host operations. All four lanes selected. Reviewer0 remains
Sol/xhigh/read_only and independent. Read the mandatory review skill and all
four lane references, workspace routes, repository AGENTS and full controlling
real-local-tier.md/design.md. No runtime tests or source writes requested.
Report findings before any new real import/calibration; leave session open.


## Post-review direct-fix revision

The unchanged independent report applies to reviewed 4c6e67d. Its requested
narrow S-B1/S-I1 fixes are consolidated in final head
4773f6a08734e7c06abfb73eabf625d493f05552, with first three commits unchanged.
All 24 focused stub checks passed; full source inspection and step 9
dispositions are in review.md. Actual integration remains a separate gate.
The complete current series and diff are retained in the session-prefixed
final-series-v10.txt and final-diff-v10.patch artifacts. No migration, release,
deployment or external consumer was introduced.
