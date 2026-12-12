# Registry SDK and input-update ports: final review packet

Both intended source units are committed and frozen; coherent quick checks pass.
Complete63 inventory is finished and root-matched to Git. Assigned reviewer0
(Sol/xhigh/read_only, roster34), actual turn01a17358-4f9a-7d93-810d-e533a9b34e25,
without overrides, fallback or nested reviewer. Final review COMPLETE at0294:
Important R1 and Advisory A1; no Blocking or other findings. Remediation pending.

## Outcome and scope

Replace confctl's custom vpsAdmin HTTP/auth-discovery code with registry
`vpsadmin-client` 0.1.0. Port default-branch guarded input updates (55071776) and
caller Ruby-environment startup independence (822c0e35) to the Rust implementation.
The user authorized implementation on 2026-10-25, accepted Rust 1.95 and fixed
API7 TOTP/password-reset authentication, and requested current configuration
updates plus the final Rust provider pin in the test worktree.

Product worktree: `worktrees/2026-10-17-confctl-rust-rewrite-plan/confctl-product-independent`.
Branch: `2026-10-17-confctl-rust-rewrite-plan-product`.
Implementation baseline: `60fb38d2c40c82fea828b502d7f92d448fd593c7`.
Complete comparison base: `cc40679d267165aecfa569128438bb55fe910268`.
SDK commit62: `fd43a26eb93ceb558d28a55d3415b5dc4affa29a`, parent exact60fb,
8 paths/+535/-1081. Root read message and committed path list; normal full-tree
hooks passed, index empty and remaining owner1 source preserved.
Final port commit63/head: `0294eb73f18c2cde6b04e93076631b915736f418`,
tree`ff1a3e76862611d041580fcc9b97351c87629393`, parent exactfd43.
27 paths/+2613/-335; normal full-tree hooks0. Whole source/index/untracked clean.
Root independently read head/tree/parent/message,63count,diffcheck and clean.
Accepted execution brief: design.md:18688.

Owner0 owns Cargo/API/data-generation fixtures/docs. Owner1 owns graph/ancestry/
transaction/CLI/startup tests/docs. Root serializes Git operations. Intended split:
client replacement first, then upstream behavior port, with supporting tests/docs
in each owner. No database migrations. Existing generated Nix data and lock format
remain readable; operational side effects are not undone by software rollback.

## Acceptance and accepted boundaries

- Registry source/checksum 2099d96e698e23912879cc15a32097c920f0db96976c2bee671a5ce2239777d0;
  no Git/path fallback, SDK changes or reimplementation of dynamic discovery.
- Generated typed API7 calls, includes and resolved/lazy associations; one network
  list call without implicit pagination, preserving order/duplicates/4/6 selection.
- Protected prompts, cancellation/EOF, expiry-triggered fresh login, reset-password
  credential reuse and redacted errors; no failed-action replay.
- Original gen-data rendering, mutation lock, normal bytes and atomic/partial file
  publication contract remain in place. Finite SDK transport limits documented.
- Opt-in forward-only root/channel/machine updates, check-update and full-revision
  JSON. Complete logical version7 lock graph/follows, terminal target deduplication.
- Same-source GitHub full-SHA equality/ancestry; changed unsupported sources are
  errors. Shared mirror locks and complete Git history; native Git owns ancestry.
- Separate reference/candidate locks, tracked clean checkout, snapshot recheck and
  atomic installation. Policy/evidence exits 3/1 preserved; hooks run after install
  and failure retains accepted lock. Check-update leaves checkout untouched.
- Rust startup ignores Ruby preloads while child Git hooks retain caller env.
- Proportionate existing fixtures; no new VM framework, default merge, production
  API operation, deployment, GC/profile/root or session lifecycle action.

## Review selection and history

HIGH risk: authentication/secrets, public CLI and persisted lock updates.
The user explicitly asked to avoid overengineering the roughly 8k-line Ruby tool.
Assess actual supported needs and remove duplicate client/protocol work; do not
expand test frameworks or operational ceremony.
All four lanes apply: general; architecture/repetition; scope/proportionality;
risk/compatibility. Retained independent reviewer0, Sol/xhigh/read_only, roster34;
verify eligibility again at assignment, no override or nested reviewer.

Complete series/final diff and migration/update-stream inventory:
branch-history-final63-addendum.md (root read in full and matched all63 entries).
Incorporate branch-history-final-inventory.md and complete60/61
addenda plus review.md's exact 60fb narrow correction. Protected first39 and genuine
448 creation ancestry remain unchanged. Earlier evidence retains its source
identity. Reviewer must explicitly conclude complete history, obsolete approaches,
consolidation and migration provenance, including no database migrations.

Quick verification COMPLETE/PASS before serial commits:

- Actual normal CLI reference generation passed in quick2; final drift passed.
- Latest production wholefmt/check workspace/all-target/all-feature/strictClippy
  passed in `.cache/sdk-ports-remaining-3/` after changelog regression repair.
- SDK3 and gen_data10 passed in remaining1; that source is unchanged.
- Input/CLI/error/channel filters passed in remaining2 (overlapping, not a unique sum).
- Shared Git tests: changes_command11, input_mutation_command23, input_git2 passed
  in remaining3, including native-failure/cancel/PID/PTY/pager contracts.
- Reference renderer5 and CLI drift passed in remaining4 after the exact command
  count was updated30->31 with an explicit check-update assertion.
- Completed first failures remain in quick1-4 and remaining1-3. Repairs were digest
  hex formatting, fixture receiver/lifetime, validv7 prerequisite, native changelog
  failure classification/fakeGit protocol, and command count. Assertions were
  preserved; no failed result is relabeled as a pass.
- The initial utility lacked independently reported policy; next standalone utility
  ended before workload on an erroneous marker-file assumption. Root announced
  monitor-skill parent fallback; no duplicate workload was launched.

Original custom vpsAdmin data generation and guarded input mutation owners are
protected prefix commits0e43efc/f5cda5c. The new units implement the user's later
registry-SDK replacement and upstream additions; no oldcustom-client fallback is
retained in the final source. Inventory must preserve those protected objects
and assess the complete series without treating publication alone as necessity.

Default tests and one new public package/smoke are after final review. Site pin
is a later source/pin deliverable with paired review; current site0c3/provider9d
is not qualified by this review or by the new product results.


## Interim reviewer findings at 0294 (original reports)

Reviewer0, Advisory A1, general/risk documentation:

> Review in progress on clean 0294eb73/tree ff1a3e76. Established Advisory (general/risk documentation), commit0294: docs/compatibility.md:253–258 still promises baseline first-segment lock-array lookup and setter restoration, saying recursive follows would change behavior. Current src/inputs/lock.rs:60–69 resolves through LockGraph and :160 onward restores through complete follows; docs/flake-inputs.md:149,176–180,339 correctly describes the new contract. Replace the stale compatibility paragraph with the intentional complete-v7/follows change and identify immutable observations as historical. No Blocking/Important finding established yet; SDK/input boundary and complete63/evidence review continue. No edits or executions performed.

Reviewer0, Important R1, general + risk/compatibility:

> Established Important R1 (general + risk/compatibility), commit0294eb73, src/inputs/forward.rs:174–179 and195–200: validate_forward turns every non-cancellation comparison ConfctlError into e.to_string(), caches only String, then returns a fresh Configuration. compare/input_git can return ProcessFailure with exact native status, stdout/stderr captures and cleanup secondaries (input_git.rs:284–293,338–359,413–417). String conversion drops that ownership before app finalization. Even an ordinary clone/fetch failure loses native exit/signal from the returned error; a log/drain failure additionally releases its only complete or partial spool before InvocationLog::finish or app fallback retention can preserve it. This violates the existing evidence contract in process/mod.rs:262–270 and app.rs:615–650; Display intentionally omits ProcessFailure evidence and Cleanup secondaries. Keep typed comparison failures owned through final reporting, while deduplicating transport calls and collecting path labels; no new framework needed. Add a focused regression with ProcessFailure/captures+secondary to show aggregation retains native/evidence ownership and exit1. Earlier Advisory stale compatibility paragraph remains. Review continues with complete63/source/evidence conclusions; no execution or mutations by reviewer.

Root disposition: fix both findings within the already accepted behavior; owner1
owns source/tests/docs and affected quick checks. Root supplied the exact plain
compatibility paragraph. No Git/index/head change until final report and serial
amendment release. Reviewer continues immutable0294; no approval of dirty fixes
is requested. Full review remains in progress.


## Final review disposition at 0294

Reviewer0 completed all four lanes and the complete63 history/migration review at
immutable0294/treeff1a3e. Saved Sol/xhigh/read_only identity and roster34 verified;
no override/fallback/nested reviewer or executions. Exact final report is retained
in the session conversation. Important R1 and Advisory A1 above are the complete
finding set; no Blocking or additional findings. SDK62 has no source finding.

Architecture and scope were accepted: SDK owns transport/generated API, confctl
owns prompts/cancellation/data projection; one graph, one guard policy and one
mirror owner. R1 is a loss of existing error ownership, not a request for a new
error framework. Complete63 ordered series/parents/final diff, protected39,
genuine448, exact61 and preservation refs were independently verified. No obsolete
client/resolver fallback, redundant new tail or repeated pin/dependency stream
needs further consolidation. Pending review fixes should remain in owner63.
No database migrations; paired operator/helper rollback, writer and intentional
API7/Rust1.95/full-follows compatibility boundaries remain as inventoried.

Root accepts the review and requires both corrections before long qualification.
Owner1 is preparing the narrow typed-error retention plus exact root-written
compatibility prose, with focused regression and affected quick checks. HEAD
remains0294 until root authorizes a normal-hook amendment with an oldhead
preservation ref. Root will directly inspect the fix under skill step9, and use
step10 only if its design or public contract expands; no rubber-stamp rerun.
Default/Nix/hosted/site qualifications remain unrun for the new source.

## Direct correction acceptance before amendment

Root inspected the complete four-file R1/A1 patch and the existing error collector.
Comparison cache entries now refer to owned typed failures; aliases reuse one
comparison and retain every path label. The original ProcessFailure and Cleanup
secondaries reach existing final reporting, including when cancellation follows
an earlier failure. Tests cover spool lifetime, status17, completeness, secondary
ownership, deduplication, cancellation and actual app exit1/durable raw evidence.
The exact root-written compatibility paragraph identifies complete follows as
intentional and immutable Ruby observations as historical.

Owner1 batch2 native55852 terminal0: fmt, locked workspace/all-target/all-feature
check, strict Clippy, inputs19, errors6, diagnostic retention12 and mutation
command23 passed. Root read statuses and relevant completed logs under
`.cache/input-port-review-fix-2/`. Batch1/import compile failure remains failed.
This is a narrow step9 correction within the reviewed contract; no new design or
public interface calls for step10 review. Reviewer conclusions remain at0294,
and root's correction acceptance is separate. Owner1 released for a normal-hook
amendment of owner63 with old0294 preserved; final identity/clean readback pending.

Normal-hook amendment completed native84085/status0. Final owner63 is
46e38606773417e0724134a257b4afec1a5a0e45, tree
a1a6c849dd89b9af15a1f5f73a0616fe2cfbf3b4, unchanged parentfd43.
Root read exact four-path +268/-13 delta,63-count, preservation ref and completed
amendment log/status. Worktree/index clean; first62 unchanged. Review remains
bound to0294 plus separately accepted narrow correction; no reviewer rerun.
Owner0 released for default/public-package qualification at exact46e3860.

## Additional package-discovered mirror lifetime correction

The first exact46 public package compiled, then doCheck failed at the mirror-lock
fixture's immediate independent reacquisition after owner drop (WouldBlock).
Default tests at46 passed618/0/2; failed package library453/1/1 remains failed.
The actual historical descriptor holder is unknown. Owner1's bounded correction
explicitly unlocks the existing flock at Mirror Drop, after the unchanged awaited
Git-child boundary. The existing fixture holds a duplicated open-file description,
proves waiter cancellation leaves the owner locked, and requires immediate
reacquisition after owner drop while the duplicate stays open. No retry/sleep,
assertion relaxation, new abstraction or public contract.

Source delta46→candidate: only src/operations/input_git.rs,+18/-1. Root read patch
and completed focused records under `.cache/input-mirror-lifetime-fix-1/`:
fmt/check/all-target-all-feature strictClippy0; mirror2, inputs19, mutation23 and
changes11 passed. Native73122 terminal0. Owner1 released for normal-hook fold
into owner63 with old46 preserved. Final identity pending. This additional change
will receive a bounded affected independent review before new-head qualification;
no replay of the unrelated SDK/full63 review is requested.

Additional correction committed with normal hooks0 as final owner63
4722fd5dbf61ae70949ca858d8f6fe60af606587/tree34afc4e0754c2f3425ba50233f77a4a05b21152b,
parentfd43 unchanged. Old46 preserved at
refs/heads/preserve/ports-46e3860-before-mirror-unlock. Root read exact one-file
+18/-1 delta, current63 count, empty status and completed amendment0. First62
and prior preservation refs remain exact. Reviewer0 roster34 ready/independent,
saved Sol/xhigh/read_only reverified. Affected HIGH/all4 review is limited to this
shared-lock lifetime correction and interactions; reuse original full63 review,
root's accepted R1/A1 correction and existing complete inventory for unaffected
content. No new migrations, dependency/generated streams or public contract.

Affected reviewer0 final result at4722: NONE (no Blocking/Important/Advisory).
Saved Sol/xhigh/read_only, same roster34/independent reviewer, no override/fallback/
nested review. Reviewer traced actual compare/log callers, awaited ProcessRunner
joins and app retained-operation shutdown before Drop; cancelled waiters never
construct Mirror and cannot unlock the owner's OFD. Explicit unlock belongs to
existing private owner, deterministic duplicate fixture covers release mechanism
without claiming the unknown historical holder. All4 lanes and affected complete63
history/consolidation/noDB conclusions accepted; old source qualification remains
separate. Exact full report retained in conversation. Root accepts and releases
qualification2 at4722 with prepared corrected parser; no new source changes.

## Package fixture readiness correction (direct step9)

Exact4722 public package compiled and passed the corrected mirror fixture, but
library453/1/1 failed gen_data cancellation while parsing an empty fixture PID.
Owner0 traced the test marker's creation before printf completed. Only the fake
Nix fixture changes: write PID to a pending file, then same-directory mv to final
marker before unchanged exec sleep. All privacy/cancel/oldfile/PID-gone assertions
remain. Root read exact +2/-1 src/app/gen_data_tests.rs delta and completed
`.cache/sdk-gen-data-readiness-1/` statuses/log: fmt/check/alltargets/allfeatures/
strictClippy0 and app gen_data8/0, native19463 terminal0. Narrow deterministic
fixture correction introduces no product contract/design; root directly accepts
under step9, no reviewer confirmation rerun. Serial fold into owning SDK62 then
unchanged port63 replay released; exact expected final tree and oldrefs required
before fresh-head qualification3. Original4722 package failure stays failed and
its expected output is not accepted. No installed or site qualification yet.

Fixture fold accepted: final09e248e791186b2e8b0123bee5fbb007adcc0261/tree
c2e974c88d22841bf568cb9d472f90e6a7960d58; new SDK1ff63 atop exact60fb, port
range-diff '='. Root read complete range-diff/clean63/one-file +2/-1 finaldelta
and terminal fold0; expected-tree proof and both normal hooks0 retained under
.cache/sdk-readiness-fold-1. First61/protected history exact, oldrefs retained.
No additional independent confirmation of this deterministic test-only correction;
prior full/affected conclusions plus direct step9 acceptance remain distinguished.
Qualification3 released at exact09e248, no publication/site acceptance inferred.
