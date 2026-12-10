# Local Livepatch diagnostics: independent affected final review

Reviewer0, retained gpt-6.1-sol/xhigh/read-only, reviewed
`406b75524817c6205faa66a72aeddd448cb8e3d3` →
`408729edc5dffae3aefd0752d110920bc9a0e57b`, tree
`7f79293dd276645df323523dc487dc52d80825f3`, clean local diagnostic branch.
All four mandatory review lanes; conservative HIGH risk due to process ownership
and cleanup contracts. Blocking: none. Important: none. Advisory: none.

Accepted final source review. Two files231+/5−: workload.nix82+/5− and its
existing generic-safety.sh149+. Startup captures failure evidence before cleanup,
attempts partial cleanup once, reports secondary failures and bare re-raises the
original exception/traceback. Ordinary failure still exits unsuccessfully;
non-Exception control flow still propagates. Existing successful partial-cleanup
JSON does not turn failed startup into success, and failed cleanup cannot emit
its success receipt. Success stdout/result schemas are unchanged.

Classifier diagnostics use the original deciding observations, without additional
proc reads, altered ordering or changed ownership/token-membership decisions.
Foreign processes remain ineligible for signalling. Existing identity rechecks,
gone/exited outcomes and PID/signal race boundary remain. Workload dimensions,
progress/aging, ownership format and15/30/20+5-second deadlines are unchanged.

Evidence capture uses STATE directory-relative O_NOFOLLOW/O_NONBLOCK reads,
regular-file checks and descriptor closure. Only13fixed files are selected:
pids.json plus six error/log pairs, each≤8KiB, raw payload≤104KiB within128KiB.
UTF-8 replacement cannot expand an emitted tail above8KiB. Missing/unreadable/
nonregular/truncated evidence is identified. No owner.json/token, environments,
arbitrary argv or unrelated paths are selected. Diagnostic sink failures preserve
the primary exception and classification. No new leak, uncapped read, suppressed
primary or false success found. Existing shell/profile artifacts already retain
stderr; no workflow, collector, schema or consumer adaptation is needed.

Reviewer inspected generated-helper matrix and retained evidence without running
tests. Cases cover six startup/capture/cleanup/control-flow combinations, original
traceback/cleanup-once, same deciding reads, no foreign signals, sink failure,
caps/invalid UTF-8/partial files and symlink/directory/FIFO rejection, plus existing
owned/gone/exited/success behavior. Managed check6cc...e06f really failed127 after
25.6s because its prepared profile paths were relative and the fixture changes
cwd. Passed prefix remains separately attributed. Wrapper-only absolute-path
repair, actual dependency preflight and exact text-fixture GC recovery changed
no source; only the outstanding profile tail subsequently passed. This is split
quick evidence, not a successful whole-wrapper run. Original full quick.log is
unavailable; terminal receipt and separate logs remain. Normal hooks passed;
recorded message-width warning stays within the repository80-character limit.

Complete series fromf2b3 contains078164c4,b6e54a56,d1ef52fb,9783ab9d,
fae5143d9,406b75524,408729edc; final diff128files+942/−1145. Unchanged firstsix
reviews retain original attribution. New diagnostics/tests form one coherent
commit; e91split/95routing remain outside ancestry on preserved refs. No obsolete
implementation, WIP chain, migrations or repeated dependency/input/pin/generated
streams. Consumer72d2/providerd1 is unchanged. Documentation placement is sound:
internal helper/tests/commit own behavior, session records own exact incident and
validation limits; no product recovery/upgrade/entry-point guidance was removed.

No real VM/Livepatch qualification at408 has run. The changed helper is a distinct
input and does not inherit tested406 identity. Livepatch48188755809 startup cause
and missing row remain unresolved; main48188755744 communication loss is separate
and proves neither safety nor fault of this patch. Review authorizes no rerun,
publication, integration, deployment or lifecycle action. Reviewer performed no
writes/tests/builds/VM/API/SSH/publication/lifecycle actions.
