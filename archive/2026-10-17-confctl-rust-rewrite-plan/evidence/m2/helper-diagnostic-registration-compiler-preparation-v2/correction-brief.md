### Registration/compiler v1 frozen source conformance: corrections required

Architect readback of the excluded
`evidence/m2/helper-diagnostic-registration-compiler-preparation-v1/`
packet `d4bd2bb78160d4166aa07100e09d8ba4ca8ee252be234a8b8bb25c9f795feda4`,
manifest `1aee2aae61370b6fe0dcd873032252bfc5ff3c42a8ed87a91e6aecb3aaa8ef63`.
The actual operational sources read in full were `compiler-runner.py`
(`d2070cedbc69f9a8be48e99c9d2ee636380ed32483d64a97fa3a1983f4d82bae`)
and `compiler-readback.py`
(`5f22e23e8afdd43d5bc7dd6a8f6abdeeaaaeacb2b1967701573b5f6f7e2bf773`).
This assessment also covers the application/registration mapping, all32
command arguments and dependencies, receipt/artifact/source interfaces,
wait/HOLD paths, environment proposal, watcher and terminal plans, and all ten
prelaunch gaps. It reuses the accepted full fixture729224b9 and driver e159607f
audits rather than reopening their bodies or the diagnostic corpus.

Lead's integrity boundary is attributed and reused:47 support/exact49,
1078 protected pre/post/current,714 actual/724 proposed/18 exact changes/
706 unchanged/10 absent new paths,16 exact fixture mappings, two minimal root
insertions,1145 passive environment bindings,12 byte-identical declared flags
and261 archive checksum rows. These facts and lead's main README review are
not reclassified as operational proof. No broad hash/cache/closure audit was
repeated. Only design.md is changed by this assessment.

**Recommendation:** withhold v1 source-construction acceptance pending the three
bounded corrections below. They require no new runner topology, command,
signal, fault, test, source seam or proof-acquisition operation. Owner0's frozen
packet remains immutable; only lead may release a new correction export.

**Lead disposition received:** RC-SOURCE-01–03 are accepted required
corrections; v1 source construction is not accepted. Lead released owner0 only
to author a new immutable registration/compiler preparation v2. The selected
correction removes the redundant `completed-NN.json` publication, retains
checked HOLD sink outcomes including short writes, makes the fixed artifact
locator absolute, and adds the existing raw-wait definition to the schema root
union. Necessary dependent records, preparation-prefix rebasing and wording
that distinguishes retained extents from EOF are included. Preserve the
readback body except any necessary path rebasing, all32 arguments/dependencies,
environment/tools/operation root, root2 registration and16 overlay bytes.
The fullv1 audit will support a narrow delta readback after v2 freezes.
All ten prelaunch gaps remain, especially the unsupplied G01–G04. No new wait,
signal, sink, framework, probe, launcher, capture, handshake or execution
authority follows. This is status reconciliation only; no additional source
or runtime investigation was performed. Lead owns state, owner1 remains
immutable/unassigned, and codec UNKNOWN terminal/monitoring UNMET SAFE HOLD
is unchanged.

**RC-SOURCE-01 — check and retain HOLD publication outcomes.**
`compiler-runner.py:43–69` attempts the two create-new markers, raw stderr and
the full emergency record in the intended order. However, the catches at54–55,
58–59 and68–69 discard every publication exception, and57 ignores the returned
byte count from `os.write`. A short stderr write is therefore indistinguishable
in retained state from a complete independent marker. If the operation/stage
file sinks fail and stderr is partial, the later emergency record does not
identify those failed attempts. Permanent sleep still prevents advancement;
the defect is lost publication evidence, not an observed release of custody.

Keep this correction inside the existing publication path. Retain the original
failure and each sink's attempted path/fd, completed/partial/failed/unknown
outcome, returned count where available, and actual exception in owned memory.
Check stderr's count against the prepared bounded marker. A short write may be
recorded as partial and publication failure; it must not be reported complete.
Attempt the existing file markers and independent stderr even after another
sink throws. Put available publication outcomes in the existing full emergency
record, and retain any failure of that final record in memory. Preserve partial
files/bytes, create-new semantics, marker-before-detail order, returned handles,
open/closed resource truth and the permanent nonreturning HOLD. Do not overwrite
a partial marker, replay a wait, signal, add a handler, add another sink or
advance to a stage. This needs no generic publication framework.

The correction must not claim that allocation, formatting/repr, blocked I/O,
process death or total sink failure can always be reported. A marker attempt is
not successful publication; memory retention is not proof that the process
survived. The post-kernel-reap/pre-cache and final asynchronous windows remain
explicitly unqualified. Refresh the corresponding HOLD ledger/schema/interface
descriptions only as needed for the actual retained outcomes.

**RC-SOURCE-02 — reconcile every fixed output locator with the source.**
`monitor-paths.json:424` supplies a relative diagnostic-artifact path while the
other globals and the closed watcher interface use absolute locators. Under
the proposed canonical cwd it names the intended file, but it unnecessarily
reintroduces cwd-dependent resolution into the fixed interface. Make this
locator absolute at the existing operation root; align the operational
`artifact-contract.json:3` locator and any dependent references.

Separately, `compiler-runner.py:241` publishes
`stages/completed-%02d.json` for each invoked stage. These up-to32 duplicate
result files are absent from the monitor inventory, even though its420 rule
requires every fixed path. The ordinary per-stage `result.json` at239 already
contains the same record, and `results` is retained at240. The smallest
recommended correction is to remove only the redundant241 publication and
its dependent claims, preserving the existing result authority. If lead elects
to retain the duplicates, enumerate each absolute locator and its optional
presence in both observation and terminal inventories instead; do not leave
them implicit. This changes neither32 native commands nor their dependency
order. No consumer in the reviewed runner/readback/terminal interface requires
these duplicate files.

**RC-SOURCE-03 — expose the standalone raw-wait receipt schema.**
`compiler-runner.py:167–171` publishes an independent `wait.json` object.
`receipt-schema.json` defines its shape as `$defs/raw_wait` and references it
inside a stage's `native` at206, but the root `oneOf` at237–258 omits it. The
separate wait object lacks the stage result's `status`, `native` and
`predicate_pass` fields and every other root branch's required shape. Thus the proposed root
receipt interface does not describe one of its own published native receipts.
Add the existing `#/$defs/raw_wait` branch to the root union, or explicitly
document that standalone wait files use that fragment and are excluded from
the root union. The former is the smallest recommended alignment. This is a
textual schema/interface finding; no validator or candidate parser was run.
Do not use the correction to invent schemas for the still-unsupplied outer
operation, expand raw-wait authority or claim runtime schema qualification.

**Conforming construction and limits retained outside those corrections.**

- The two actual root diffs register only the named harness-free diagnostic
  test target and the private cfg(test) receipts module. The16 accepted overlay
  references remain unchanged. The planned18 writes produce8 modifications,
  10 additions and724 files with706 unchanged. The714 before-map stays
  historical after any later authorized application. No library API, product
  bin, feature, dependency, lock, Nix or default change is introduced. The
  proposed per-path application journal stops on mismatch or partial write;
  there is no apply script, materialized724 tree, rollback or cleanup here.
- The runner retains output handles before Popen, marks constructor entry,
  retains the returned Popen before identity/pidfd work, and saves child/owner
  PID/starttime and raw proc-stat bytes plus pidfd identity. Its only consuming
  wait site is exact-child `os.waitpid(..., WNOHANG)` at144. `(0,0)` remains
  pending; terminal identity is checked and the raw tuple cached at151 before
  decode/receipt I/O. `returncode` at166 is later housekeeping. Wait exception,
  ECHILD, unexpected tuple, nonterminal cached tuple, later I/O/readback failure
  or caught cancellation enters HOLD without a second wait or next stage.
  Returned handles remain strongly owned; no Popen context manager, private
  helper, communicate/poll/wait, wildcard waiter or signal is added. A
  constructor that did not return, kernel exception after reap, allocation or
  interruption before cache, default/inherited signals and final-return death
  remain unknown or unqualified exactly as stated. Saved pidfd metadata is
  not a later live-fd or owner-survival proof.
- All32 proposed commands and dependencies match the accepted sequence.
  Four independent version commands precede fmt/check/no-run/build/list/
  22 ordinary selectors/Clippy. Stages5,6,32 depend on versions;7 also requires6;
  8 requires7;9 and10–31 require the check/compile/product gates. The ordinary
  selectors are independent of9's list predicate and of each other's result.
  Stage32 can remain eligible after earlier native or predicate failure, while
  HOLD prevents all continuation. A skipped stage has `native: null` and
  `not_invoked: true`; a failed predicate never fabricates native1. The32 count
  excludes compiler/build-script/libtest descendants and outer layers. The22
  ordinary invocations are runtime checks, requiring explicit future release.
- Readback selects the actual new diagnostic and watchdog Cargo events
  separately, with exact package/manifest/source/name/kind/crate type/edition/
  features/profile, successful build-finished and fresh=false. It requires a
  unique linked rendered rustc command with cfg(test), no `--test`, and link
  output whose hash matches the event-selected executable. It records raw
  event/command offsets and hashes, actual executable/dependency identities
  and the724/application/registration/toolchain/environment/lock references.
  No glob or previous-operation artifact is substituted. The five genuine
  products and their normal library are separately selected without test cfg;
  each product's confctl dependency is checked against the selected normal
  library. Compiler verbose text remains attributed rendered text, not syscall
  argv evidence. The fixture receipt supplies the existing driver-required
  path/identity/source_packet/compiler_event/cfg_test_without_libtest fields.
  Its publication after stage7 is an intermediate compile receipt, not success
  of the whole32 batch or authorization for driver/fixture execution.
- Version streams must match pinned historical bytes with empty stderr;
  fmt must have empty streams. The ignored selector is exactly one list-only
  result. Each ordinary selector must have one named success, one running-test
  marker and one1-passed/0-failed/0-ignored summary. Strict Clippy requires the
  direct strict argv, actual current-source Checking line, native0 and
  successful build-finished. Missing or ambiguous rendered/event proof fails
  the predicate; unexpected read/decode errors propagate to HOLD. No native
  result, compilation success or lint compatibility was observed here.
- The proposed child environment is an explicit map, with the pinned1.95
  tools, reduced build-tool PATH, jobs2/incremental0/TZUTC and fresh target/tmp.
  The recorded Nix flags, repeated include/library arguments and historical
  absent rpath are retained. No shellHook, Ruby/bundle setup or Nix invocation
  is authored. Compilation/test/Clippy use locked/offline Cargo; there is no
  acquisition fallback. Actual config/cache/tool selection, offline success,
  runtime closure and declared MSRV1.88 remain unqualified. Passive binding
  identities do not close those gaps.

Retained stream evidence is the actual file extents read after direct-child
wait and local flush/fsync/close, not producer EOF, descendant reaping or sink
closure. Read `check-gates.md:6`'s “complete streams” within that explicit limit,
and clarify that wording in the dependent correction if touched. Any later
growing/mismatching extent must remain an evidence gap; neither a direct Cargo
wait nor an artifact predicate proves arbitrary late-child absence. This
ordinary finite compiler/unit boundary does not revive all-layer OWNERHOLD.

**Smallest correction export and next acceptance boundary.** Recommend a new
excluded `helper-diagnostic-registration-compiler-preparation-v2` only after
lead disposition: the local HOLD publication correction, removal of the one
duplicate-result write, absolute artifact locator, raw-wait schema entry and
necessary dependent source anchors/docs/maps/hashes. Rebase preparation paths
to the new immutable packet as necessary; preserve the proposed operation root,
32 argv/dependencies, explicit environment, tool choices, root2 diff and16
overlay bytes. Include exact operational/metadata diffs and unchanged-body
proofs so the fullv1 audit can be reused for a narrow delta readback. No change
to `compiler-readback.py` is required by these findings. No owner is assigned
or released by this architect recommendation.

All ten prelaunch gaps remain real gates: G01 concrete outer strong-handle/
wait-source/layer provenance; G02 actual current controls and startup closure;
G03 a concrete existing-tool route to contemporaneous attributed request and
first-response capture; G04 early-utility-exit disposition without waiter
takeover; G05 direct Nix-derived entry acceptance; G06 exact actual application/
724 snapshot/launch bindings; G07 signal/constructor/kernel/async limits; G08
actual offline input/tool use; G09 newly selected artifacts and raw receipts;
G10 actual monitoring evidence after release. Source acceptance can retain
unavailable postlaunch facts, but cannot assert them or bypass the prelaunch
dispositions. G01–G04 have no implementation supplied in this packet.

The watcher intent remains underlying250 yield, immediate bounded global/all32
path sweep before a further wait, recorded offsets/chunks/errors/truncation and
terminal remainder. Submitted request/first response are watcher-attributed;
native evidence exposes command/output/status/read-wait chronology, not hidden
arguments or the first handle. A tool-session string is not semantic liveness
or custody after utility exit. Early terminal completion has honest zero live
coverage. No probe, framework, private capture, handshake, relaunch, new waiter,
signal or codec recovery is authorized to solve the gaps.

Quick/long checks remain proposed, not run: first a narrow textual correction
readback, then separate lead decisions on source acceptance, exact18 application
and compiler execution including22 runtime checks. There was no candidate
parse/import/schema validation, version/format/check/build/test/Nix/native/
fault/driver/stub/server/materialization/Git or live-log inspection in this
assessment. Compatibility/deployment/recovery implications remain those of the
accepted brief: no installed change or migration; partial evidence retained;
rollback/removal would need its own exact authority. Owner1 stays immutable and
unassigned. COMMON-ROUTE remains unrun, installed native frames0/6, and codec
wrapper terminal UNKNOWN/monitoring-custody UNMET SAFE HOLD is unchanged.
