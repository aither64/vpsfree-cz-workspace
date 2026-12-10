# NFS cycle mount observation: independent affected final review

Reviewer0, retained gpt-6.1-sol/xhigh/read-only, reviewed committed
`fae5143d9f842e938c10dd92f0d3d88afc6a4d3e` →
`406b75524817c6205faa66a72aeddd448cb8e3d3`, final tree
`678dd2b7cfc1a563a0f0ff77b0f16b1a0542bec5`, clean successor branch.
All four mandatory review lanes applied, conservative HIGH risk due to namespace
and failure-test contracts. Blocking: none. Important: none. Advisory: none.

Accepted for one focused runtime validation. The two-file290+/5− change is
confined to the common fixture46+/5− and a244-line/28-example focused spec.
It reads cycle mount records through each freshly queried init PID and retains
four all-field comparisons against the original attached reader. Non-cycle
callers keep the original reader. Exact path/source/type/options and six fields
are checked; invalid PID, read failure or ambiguous/mismatched records fail
without cache/fallback. Returned fresh PID feeds unchanged cancellation control.

All66 original examples, two v3-special cases, four25-cycle loops/100cycles,
16MiB payloads, writer readiness,5-second sleeps, lifecycle transitions,
deadlines, marker checks, kernel/ABI setup and cleanup remain. Original single
VM/four-protocol accumulated history is preserved. No shared runner, resource,
consumer, selector or package contract changes. The removal of96 attach calls
is an implementation count, not measured elapsed savings.

The reviewer inspected rendered-helper specs, quick logs and source proof:
59examples/0failures/9.69s, seed17863, existing31+new28; actual registration66
names in18/16/16/16 contexts; controlled cycle execution100fresh PID/proc
reads, four old-reader guards,100sleep(5), same-PID controls and failure cleanup.
Normal formatting/hooks passed. Script-only NFS changes leave accepted metadata
receipt22f535d7f0de48adee3811365561da564146c9f263da7f891ba307f5e2d4b71e
applicable to173total/107CI parents/299scripts and unchanged non-script fields.
No redundant evaluation or image equality claim is needed. See
[implementation evidence](implementation-scheduler.md).

Source inspection does not prove that init and attached-process mount/root
rendering agree at runtime. All four protocol guards must actually pass.
Fresh lookup retains the previous indistinguishable PID-reuse race boundary;
no new PID-lifetime subsystem is warranted. Quick controlled responses do not
prove namespace equivalence, actual NFS coverage or reduced reader cost.

Final complete series fromf2b3 is078164c4,b6e54a56,d1ef52fb,9783ab9d,
fae5143d9,406b75524; full diff126files+711/−1140. Unchanged prior reviews remain
attributed to their exact ranges. Rejected split e91/routing95 are outside
delivery and preserved. No obsolete branch approach, WIP chain, migrations or
repeated dependency/input/pin/generated streams. Consumer72d2/providerd1 remains
unaffected. No product documentation change is useful because supported
selectors/resources/history stay the same; source comments and session records
own rationale and proof limits. No recovery/upgrade guidance was removed.

Require one frozen406 focused run: both full scripts,231examples total,
NFS66/100cycles/four successful protocol guards and original history/cleanup;
CPU-view165/both4GiB boots/tank/container setup/cleanup; no observed guest
OOM/kernel failure. Keep normal prebuild/fresh/timeouts/resources and failure
collection; stop unexpected local kernel builds. Use existing paired-reader
elapsed records and parent totals, without claiming whole-CI causality.
Guard/coverage failure rejects the refactor; no useful reader reduction means
report and stop rather than broaden/retry automatically. Local feasibility is
a snapshot; preparation remains unknown. Original failed full runs remain
failed. Focused success cannot establish full-suite or full-concurrency success.

Reviewer performed no writes/tests/builds/VM/API/SSH/publication/lifecycle action.
No merge/deployment approval follows; later integration needs fresh target
assessment and explicit user direction.
