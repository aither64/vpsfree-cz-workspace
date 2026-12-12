# Independent final review and dispositions

Reviewed complete confctl branch cc40679d267165aecfa569128438bb55fe910268..
cb57d8ae1cb5590cc9c4ac72d8ce58f9a4e6fdab. Reviewer0, retained
gpt-6.1-sol/xhigh/read_only, native thread01a12199-a802-7142-b4ea-972500f82470.
Identity verified from bound tracking directory after initial wrong-CWD refusal.
Full unedited reviewer message: [reviewer-report.md](reviewer-report.md).
All four mandatory lanes completed. Source inspection, not new runtime tests.

## Findings and decisions

| ID | Severity / lane | Finding | Disposition |
| --- | --- | --- | --- |
| B1 | Blocking, risk/general | ownership_linux.finish(false) leaves proven live descendants after successful parent exit; inherited PTY streams can keep drain waiting beyond the case deadline. | Fix bounded owned-identity cleanup/reaping on every capture path, reject remaining live work, bound PTY drain by capture context; actual separate-group successful-exit regressions. No broad PID killing. |
| I1 | Important, risk | site.Kernels unconditionally saves successful normalized `error`, contrary to Ruby sentinel retention. | Skip assignment, preserve displayed row/exit, prior/absent and unselected keys; new original characterization. |
| I2 | Important, general/architecture | Handled error details print inventory order instead of worker completion insertion order. | Keep table inventory order; minimal completion metadata at RunMany boundary, controlled unequal-delay two-failure characterization. |
| A1 | Advisory, measurement | Warm reset removes data/netbootable.nix instead of actual cluster/netbootable.nix. | Fix owned path and verify warm before-state. |
| A2 | Advisory, architecture/scope | Any registry advertises hard-coded runtime-kernels; manifest help/options declarations are not authoritative. | Bound the experiment explicitly and reject unsupported command registration shapes; hook-only registry help omits runtime-kernels. No broad parser expansion. |
| A3 | Advisory, measurement | Timed wall includes owned-tree observer start/finish and recursive5ms /proc sampling, contrary to uninstrumented/controller-excluded wording. | Disclose observer cost and controller CPU outside child rusage; preserve containment, no local-cost inference by subtraction. |

Implementer0 assigned direct narrow remediations. Existing39 references and
normalizers stay immutable; new edge fixtures need separate original capture
and provenance acceptance. No measurements/integration started. Review step9
allows lead inspection/focused checks for requested fixes; affected lanes rerun
only if a fix introduces unassessed design or expands a contract.

## History and compatibility conclusions

Reviewer inspected chronological76a8b15,87f8fbe,61f3d5b,cb57d8a and final diff.
Commit split coherent, no obsolete/superseded approach, compatibility shim,
repeated dependency/channel-pin stream or transitional branch migration.
No migrations. No release, deployment, external SDK use or pin transition;
empty migration lineage sound. Normal Ruby lib/bin/package and gem dependencies
unchanged. After remediations, fold direct fixes into their owning unpublished
commits and preserve mapping/provenance in this record before readiness.

Confctl owns experimental FD3/FD4 JSON-RPC2 major1 and services; actual consumers
are packaged site executable, local core/hook-driver and tests. Production
configuration still uses Ruby (recorded confctl pin7bee58a52372b95c2198ce3f2a719807a3c2c66b).
No consumer adoption is part of this experiment. Trusted executable boundary,
local versus remote SSH cancellation, per-item failures versus invocation
failure, and no next hook after failed invocation are appropriately explicit.

Static fixture/expected/raw/normalizer hashes verified;39 selected observations
are37 CLI plus2 original-hook adapters. No candidate-generated oracle records.
Raw causal validation precedes SSH canonicalization; state/modes/symlinks/store
hashes/statuses preserved. Broader parser/exception/CLI/deploy/gen-data coverage
remains unproved, within accepted scope.

## Measurement and real-tool conclusions

Reviewed rootless/private-vfs/network-none/no-agent/no-host-store launcher;
private loopback SSH, local Nix DB/closures, max-jobs0/offline cache gates and
distinct tiny seed build. No source-level production/host-store fallback found.
Image/OCI/auth/cache/runtime gates remain unrun. Namespace/source success is
not runtime acceptance. Fresh watcher execution follows required finding fixes.

Replay uses separate diagnostic and timing modes, randomized pairs, >=30 samples,
retained failure evidence and accepted-pair distributions. Observer disclosure
A3 still needs correction. No performance conclusion exists yet.

## Focused verification attempt v1

The new post-Wait PTY deadline regression timed out before the remaining
verification stages. Closing the master did not interrupt its blocking read;
the drain still waited for the reader. B1 is not closed. Direct PTY correction
and a fresh focused check precede the rest of the remediation batch. Existing
reference records and normalizers remain unchanged.

## Narrow remediation checks v2

Lead source inspection and fresh-watcher checks close B1: successful-parent
closed-stream/PTY separate-group descendants are rejected and reaped; independent
post-Wait drain respects capture context, and terminal bytes remain exact.
Explicit nonblocking PTY masters and SyscallConn ioctl setup prevent File.Fd from
disabling runtime polling. All focused/module/race checks pass at frozen source
inventory5362d2f434f19560ae88e81c21ec33a56a462f6463d86691f0e3fb69bb80f14e.

A1 reset correction and absent/present before-state regression pass. A2 narrows
accepted static registry shapes and hook-only help; focused rejection/help checks
pass. A3 is addressed in owning READMEs/manifests: observer work stays in wall
intervals, and child CPU excludes controller cost. These requested direct fixes
do not introduce a new wire field, production timeout, or wider extension parser.
Step9 applies; no review rerun is needed solely to confirm these narrow fixes.

I1/I2 source fixes and executable handler regressions pass. Lead also accepted
two new original Ruby captures after provenance/state/output inspection. Final
candidate comparison against those new references remains pending. Existing39
comparisons pass with original references and normalizers unchanged.

I1/I2 final original-reference comparisons pass (fresh Luna/low
/root/compare_remediation2, exit0,1s). Both supplemental expected records are
verbatim accepted original captures; all39 earlier records remain intact. Total
selected parity41 cases, comprising39 CLI and2 hook-adapter cases. B1/I1/I2 and
A1/A2/A3 are addressed through direct narrow fixes and focused checks. No new
design/boundary expansion requires affected-lane rerun. This resolves review
findings for the bounded experiment; broad CLI parity and performance remain
unproved. Final commit consolidation and source/history inventory follow.

## Consolidated remediated branch

All direct fixes committed with inherited hooks passing, then folded into their
owning unpublished commits without changing the final tree. Clean head
b84f45510168c19af39cc61a35ef1066859c94fb; complete chronological series:

- a57a9bd37827842e21c3e34693449d6eb57b8557 (catalogue; reviewed76a8b15)
- c2cc543a153fb524c2961a0df9f14acee0c5e2e1 (harness; reviewed87f8fbe)
- 25ddde9bbd238f2cbcf355b677dfe7725664a160 (prototype; reviewed61f3d5b)
- b84f45510168c19af39cc61a35ef1066859c94fb (real tier; reviewedcb57d8a)

Base cc40679d267165aecfa569128438bb55fe910268 unchanged. Parent inspected complete
series/final diff against the completed review and narrow remediations. No
superseded approach, pin stream, compatibility shim or migration was added; no
release/deployment/external consumer uses this experiment. Reviewer history and
empty-migration conclusions still apply, with step9 verification of direct fixes.
Pre-consolidation tree equals final tree; all159 module-owned v3 hashes match.
Range-diff, full final diff and series inventories retained in /tmp under the
existing session prefix. Source165 files; no production Ruby/default changes.
Final package identities/all41 check follow before timing. No push/merge/deploy.

Real-image prerequisite correction: image.nix adds only pinned pkgs.gawk and
pkgs.gnugrep to the existing /bin buildEnv. Other literal entry commands already
have explicit providers. No bootstrap logic, protocol, host access, privilege,
network, namespace or deployment boundary changed. Lead inspected this bounded
dependency correction directly; no new design/affected review lane is introduced.
Nixfmt/diff checks pass; inherited commit hooks pass. Final fourth commit amended
to47ce8c93cc5f1bc53704af461034af41a274808d; first three commits unchanged.
Clean159-file inventoryfc82ad4929c526e72c9cf8297d12d1c29031093450f46911e756b311fd26b2d0
(v4) differs from v3 only in this two-line image declaration. Immutable41
reference/provenance/normalizer proof unchanged. Final packages/parity and full
image dry-plan follow before realization.

## Shared loaded-image launcher affected-lane review

Reviewer0 independently reviewed all four affected lanes at clean4c6e67d,
complete four-commit history and final diff. Full unchanged report:
[storage-review-report.md](storage-review-report.md). History coherent, no
obsolete paths/repeated pin updates or migrations, accepted bounded ownership
interface proportional. Two required findings prevent real integration:

- Blocking S-B1: --rm removes --cidfile before the post-return check; stub
  incorrectly preserves it. Persist real identity before removal, retain
  automatic foreground removal, regress two serial runs and removal semantics.
- Important S-I1: recursive accounting can delay the enforced capacity reading.
  Recheck available bytes/inodes after accounting immediately before creation;
  regress capacity loss during accounting with no run call.

Lead accepts both findings and assigns direct requested remediations to
implementer0, retaining isolation/state shape/unknown-work refusal and all41
immutable references. No guessed identity, additional cleanup or image change.
N1000 frozen-v4 replay continues independently; real import remains blocked.
Use step9 focused inspection/checks for bounded direct fixes, step10 affected
rerun only if implementation expands the assessed contract.

The direct fixes are coded and frozen as v10, inventory
`5925cf460a130c852af6fab59151b4634c03c734489137cdbc70e4e767326094`.
Lead inspected the complete three-path diff and verified all 160 source hashes.
Container creation retains the reviewed isolation arguments. Its actual full
ID is copied and fsynced before attached start; the launcher no longer depends
on Podman's cidfile surviving automatic removal. Fresh capacity gates precede
creation and start. The 24-method stub suite covers cidfile removal, two serial
runs, and capacity loss during accounting or creation. Focused runtime results
remain pending; both findings stay open until those checks pass. No image,
public interface, state schema, or measured binary changes are involved.


## Storage-review narrow fixes verified

Fresh Luna/low watcher `/root/check_shared_launcher_v10_guard_fix` completed
all 24 actual-launcher stub tests: exit 0, 68.710s test time, 69s elapsed.
Complete log and exact status are retained at
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-shared-launcher-tests-v10-attempt2.log`
and its `.status` sibling. Lead inspected the passing report and the full
three-path diff against S-B1/S-I1. Automatic cidfile removal is modeled; the
actual full ID is persisted and fsynced before attached start. Both serial
runs finish with distinct actual IDs. Capacity loss during accounting refuses
creation; loss during creation refuses start while retaining known identity.

S-B1 and S-I1 are resolved for the reviewed launcher by their requested direct
remediations and focused checks under step 9. No public interface/state schema,
isolation, image, workload or measured binary changed; no new design requires
an affected-lane rerun. Real OCI identity, SSH, cache and timing remain separate
integration gates. No actual real-tool success follows from these stubs.

Consolidated clean head `4773f6a08734e7c06abfb73eabf625d493f05552` retains
unchanged first three commits a57a9bd, c2cc543 and 25ddde9; only the owning fourth
commit changed from reviewed 4c6e67d. All 160 v10 source hashes match, with all
89 immutable reference/provenance/normalizer proofs unchanged. No obsolete path,
pin stream or migration was introduced. No release, deployment or supported
external consumer exists. Inherited commit hooks passed; no bypass occurred.
