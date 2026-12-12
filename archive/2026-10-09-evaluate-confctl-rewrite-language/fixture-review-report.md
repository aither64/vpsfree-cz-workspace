# Final affected review: canonical fixture and preseed gate

Reviewer0, retained gpt-6.1-sol/xhigh/read_only. Reviewed head
278ec81a77230f9a255d4fe4223c23f5c553f8cb; base
cc40679d267165aecfa569128438bb55fe910268. This report is the lead's retained
copy of the independently delivered review. No runtime tests were executed by
the reviewer.

One Important finding; no Blocking findings.

F-I1 — Important — General and risk/compatibility — executable-bit mutations
can pass the final canonical-source gate.
Evidence: tests/compat/real-local/entry.sh:100 inventories only each file's
SHA256 bytes; :115 rechecks only those bytes; :184-186 checks tracked names only.
:171-177 compares the previously captured source-metadata JSON, captured at
:359, rather than a current source identity. All are in commit
278ec81a77230f9a255d4fe4223c23f5c553f8cb.
Concrete static counterexample: after source metadata has been captured, an
untimed client/trace changes a tracked input's owner-executable bit (e.g. chmod
u+x cluster/inventory.nix) without changing bytes or tracked names. All final
checks still pass and :376-377 can write a passed receipt and reach compat-real,
although the copied Git source's NAR identity differs from configurationSources.
The later driver preserves modes when copying fixtures. This contradicts
README:64's input-mutation refusal and weakens the claim that the measured
configuration remains the canonical source. The retained source receipts
explicitly compare executable bits, but do not protect this later interval.
Smallest correction: inventory and compare the NAR-relevant owner-executable
boolean alongside each byte hash, against the immutable source at initial
snapshot and final refusal. Do not require irrelevant ownership/write-mode
equality: owner-writable working copies are intentional. Add one actual
shell-segment stub case that changes only this bit during the trace and requires
refusal before the sentinel. This is a source-derived counterexample; the
reviewer did not execute it. Fix or record an explicit decision before
continuing under mandatory-change-review.

All four affected lanes were inspected directly:

- General: fixed-scale exact schema/type/value comparisons, all-four comparison
  before cache queries/builds, local recursive registration/reference checks,
  metadata byte hashes before/after cache setup, N1 environment agreement and
  fresh final receipt are coherent apart from F-I1. The 17 tests exercise the
  actual embedded comparator and owning shell segment, including failure paths;
  they use Nix/SSH command stubs and do not establish real-tool agreement.
- Architecture/repetition: real-local owns the fixture, normalization and gate.
  The producer uses original Ruby evaluation; the consumer is the image entry,
  with compat-real receiving gated fixtures. Raw oracle/nixpkgs and measured
  client identities stay distinct from canonical URL strings and normalized
  config-source objects. Output context is retained through outputPath;
  derivation hashes avoid retaining .drv closures. The small fixed
  producer/projection duplication is intentional comparison across this
  boundary, not a second production evaluator. No new external consumer/pin or
  speculative shared provider was found.
- Scope/proportionality: the affected delta from
  4773f6a08734e7c06abfb73eabf625d493f05552 is exactly five real-local files.
  No normalizer, measured executable, production CLI, protocol or
  storage-launcher change accompanies it. fetchTree delegates normalization/NAR
  identity to Nix; inspection helpers remain evidence artifacts. Unsupported
  runtime/deploy variants remain deliberately outside the prototype.
- Risk/compatibility: strict internal schema1 rejects abandoned string/outPath
  shapes instead of silently adapting them. No released/adopted predecessor
  requires a decoder or conversion. Original configs/reference closures are
  retained; normalized source records have empty registered references.
  Existing retained-storage ownership, serial-lock/capacity and durable-ID
  remediations are unaffected and remain covered by the prior review plus
  recorded step-9 checks. New image identity must use a new validated tuple;
  old retained roots remain untouched.

Verification was read-only inspection and artifact hashing, with no tests,
Nix, image, probe or runtime execution. Exact trusted session was confirmed by
dev-session current in the bound tracking CWD; both DEV_SESSION markers were
absent, allowed by the thread binding. Live retained reviewer0 settings matched
gpt-6.1-sol/xhigh/read_only and thread
01a12199-a802-7142-b4ea-972500f82470. Applicable workspace/repository guidance,
mandatory skill/all four references, packet, controlling design, code/tests and
earlier remediation records were read.

All 161 frozen application paths match inventory SHA256
6d0c716641fc566ea77f7c7e9024f6ed198bd7af127aee3bc9ec1714b5661d87.
Reviewer independently verified all linked v17c artifact hashes, exact UTF-8
manifestProducerJson bytes against their bundle origin, the pinned Nix executable
hash, and all eight NAR-command stdout/stderr/status receipts. Four
original/normalized NAR pairs agree. This supports source-only acceptance; it
does not prove Git/container/runtime identity. The recorded 17-test and
nine-stage acceptance evidence was inspected rather than rerun.

Whole-branch history and migrations:
Base cc40679d267165aecfa569128438bb55fe910268; complete chronological series:

1. a57a9bd37827842e21c3e34693449d6eb57b8557 — compatibility catalogue
2. c2cc543a153fb524c2961a0df9f14acee0c5e2e1 — executable characterization
3. 25ddde9bbd238f2cbcf355b677dfe7725664a160 — bounded Go prototype
4. 278ec81a77230f9a255d4fe4223c23f5c553f8cb — real-tool fixtures/launcher

The first three are unchanged from the retained full review; final diff is
additive experiment/test/documentation plus opt-in flake outputs. Worktree/index
were clean. The four logical commits retain final designs directly; prior
assembly/canonical/serialization/storage iterations and direct fixes are
consolidated into their owning fourth commit. No obsolete unmerged approaches,
transitional migrations or abandoned dual-read/write paths remain. No
migrations. No releases, production deployment, downstream-pin updates or
externally adopted schema/SDK predecessor require an intermediate lineage or
coordinated rollout.

Residual acceptance gates: independent private Git metadata/projection agreement
using exact entry projection and pinned tools (host-only IFD=false); bounded
complete derivation plan/realization; corrected archive regular-file topology/
bytes; fresh image/private tuple/capacity; current OCI/mount/network/credential/
loopback-SSH acceptance; cache/seed availability and all-four runtime agreement
before timing. Previous image isolation success cannot substitute for corrected
image acceptance. Replay/reference parity does not prove the full CLI/deployment
surface or real-tool speedup. No corrected runtime samples or performance
conclusion are approved by source acceptance.

Review outcome: affected review complete with F-I1 requiring remediation or an
explicit recorded decision. Read-only assignment preserved; no application/
tracking writes or lifecycle/cleanup operations; session left open.

## Lead disposition

Fix F-I1 within the reviewed boundary and verify through focused inspection and
the actual shell-segment regression under skill step 9. No design expansion or
review rerun is needed for this direct correction. Integration remains gated
until its check passes and the fix is consolidated into the fourth commit.

## Step 9 closure

F-I1 is resolved at `5f84b51b47f1ac9c9a4db00be7431edc2829d88c`. The lead inspected the exact
three-file fix and unchanged shell/projection boundary. All 19 actual gate
regressions passed in 132.092s (watcher elapsed 132.300s), including bit-only
trace mutation refusal, initial executable mismatch and permitted write-mode
differences. Frozen source/artifact checks passed; all 161 source hashes remain
unchanged after active Overcommit hooks. The worktree is clean and the fix is
consolidated into the fourth owning commit. No new design or boundary was
introduced; step 9 applies without a review rerun.

[Closure receipt](evidence/fixture-review-closure-v18.json) retains raw-check
identities. Private-Git projection, image construction and real runtime gates
remain pending. This closes the finding, not the measurement experiment.
