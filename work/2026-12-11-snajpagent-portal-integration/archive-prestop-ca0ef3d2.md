# Archive holds on the sealed writer's Queue read

Exact source `ca0ef3d228918cbc6c74fde8730fabee8acca4cc`, native
`a78fe113c5748a2c9d5dceed53fc9709ce0e5bbc`, installed attempt
[19169](/tmp/sj-fork-ca0ef3d2.LW5xO6e7/outcome.md). Six same-child
`InspectCurrent` command-to-close intervals were 1.811, 1.840, 1.940, 1.980,
1.923 and 1.926 seconds (11.420 seconds in all). The 42.556-second Ruby loop
included separate Go preflight and continuation command envelopes. The Go command
scope has a 30-second budget. Each host helper is capped at 25 seconds within
that budget. The guest saw zero host Stop and retained neither the exact helper
replies nor the in-progress phase or prepare receipt.

## Local discriminator

The existing Fork native fixture on the qualified executable read an exact
empty Queue before sealing. After `Prepared`, the exact original passive
receipt lookup and the same journal pin still succeeded. The same sealed owner
advertised Queue read and returned `invalid SV/1 message: queue page` in 65 ms.
The native UI closes input on preparation, and the passive Queue request uses
the same turn enqueue that refuses closed input. The read fails before any
deadline is needed. [Native control](/tmp/sj-fork-archive-local.Kfzi1YS6/native.log)

The existing Go Archive fixture, extended in a disposable archive of the exact
commit, passed two ordinary Fork samples with four running inspections and two
history pages. Injecting the native's Queue refusal into the next sample held
before the second running inspection and before paging. The separate stopped
recovery path can then add one `InspectCurrent` without any Stop. The resulting
`2 + 2 + 1 + 1` is compatible with the guest trace. The original guest phase
remains unclassified. Five focused Web cases (cost across 0/1/48 rows, Fork
origin, this Queue refusal, cold-only upload and archived app eligibility)
passed with Go 1.26.6. An initial scratch native extension did not compile. It
was dropped after the separate qualified-native result arrived. Product trees
were untouched. [Go controls](/tmp/s5-archive-preshutdown.txHNS1FG/host-controls.log) · [Scratch patch](/tmp/s5-archive-preshutdown.txHNS1FG/host-control.patch)

## Correction boundary

The live pre-prepare sample must still prove an empty Queue, protect the exact
journal, and bracket it with fresh host, supervisor and worker joins. The
prepared phase must prove the same writer and watermark using its exact scoped
`Prepared` receipt, which native issues only with an empty Queue and no edit.
A portal correction can place Queue proof at these distinct phases without
changing the ordinal host admissions or deadlines. A bound record without a
validated receipt needs a passive lookup of its original request before any
post-seal assumption. Current solo and cohort callers supply a nonnil bind
callback on that passive path, while the helper requires nil. Unknown and
rejected outcomes remain held and must never be resubmitted.

Live B's cohort recheck requires Queue from the lead and each member again
after sealing. Live Delete shares the same shutdown continuation. Archived
Delete and cold inventory use the already drained original invocation and
stopped journal and consume no live Queue. The stopped reader's independent
8-second Go and 10-second Ruby envelopes have no installed stopped latency
sample. The existing original-root join for cohorts or DirectCovered solos and
cold-only cross-app solo eligibility remain separate. The installed 5→4 switch,
Revive and Delete were not reached in attempt 19169.

## Web correction

Commit `3b5d8e1754f14b6302efd95ef9e0030c43294189`, tree
`b7b1ea84cdbd639d4d710e69de7337eb4fa2cd29`, is one child of `ca0ef3d2`
in `dev-workspace-archive-queue`. Recovery ref
`refs/recovery/2026-12-11-snajpagent-portal-integration/archive-queue-ca0ef3d2`
retains the exact committed patch. The four affected Web paths are unchanged
between `afbdcbe4` and `15aa4089`. The full-index patch for assembly is
`/tmp/s5-archive-queue.rXCT8rnD/web-archive-queue.patch`, SHA-256
`d2fc063778e8779a2a8952865769ad8ce4ff979400d9a5f178dcadce57515eb7`.
The local commit and its read-only check use byte-identical diffs. The command
recovery change `6e3a9bd8` stays in implementer 4's separate package. The index
and ref window was released to 4, then 0 for assembly.

The Web pass matches the current operation's durable solo record or the
validated cohort record. It joins the original ready writer, origin and
final journal pin to the bound request before substituting its Prepared
Queue evidence or deferring an unresolved binding to passive lookup. It
still joins the full snapshot including the lock identity. In a partially
bound cohort, the selected member precedes receipt use and every required
generation-zero writer still reads Queue. Proved Prepared and unresolved
bound Fork and prepared live Delete rechecks use 0 Queue reads, 2 host
inspections and 1 protected page each. An unbound refusal uses 1 Queue read,
1 inspection and no page. A changed cut, owner, lock or lost authority holds.
The 0/1/48-row fixture retains two host checks, two supervisor and two worker
joins, one protected page and unchanged receipt admission counts each time.

This whole range adds one correction and its tests. It changes no persistent
format, migrations, generated assets, provider or version pins, lifecycle
procedure, public options, deadlines, native source or private reader. The
operator instructions in `docs/session-archive-recovery.md` still apply.
Live command recovery, resumed-cohort schema-5 decoding, and installed guest
acceptance are separate evidence. The schema-5 producer/decoder disagreement
was identified at `portal/internal/session/lifecycle.go:601` and allocated
separately. There is no new claim for stopped cross-app inventory or Delete.

A fresh Luna/low watcher ran the exact patch from 19:28:12 to 19:34:07 UTC,
command session `24207`, exit 0. The installed utility selection and the
Nix Go 1.26.6/GCC identities are in `logs/watcher-policy.log` and `verify.sh`.
Normal and race runs each passed 12 tests and 62 subtests with no skips, in
12.076 and 37.427 seconds of Go package time. Restoring the previous Queue
RPC for the prepared writer with a scratch Go overlay reproduced the expected
hold in `TestSnajpagentArchiveForkQueueEvidence/prepared`. The fixed path
passes with the same refusal configured. Implementer 4's independently retained
real native test supplies the measured refusal and successful passive lookup.
The mixed cohort and Resume checks isolate the Web selection and writer
admission. Installed cohort, drain and profile transition were not exercised.
See `/tmp/s5-archive-queue.rXCT8rnD/logs/` for the selector and normal, red and
race evidence. The first scratch test used the pre-preparation fixture gate
after creating an in-progress journal and was corrected to use the lifecycle
owner's admission. The duplicate scratch source and transient test text were
removed after checks no longer consumed them (23,027,712 allocated bytes).
The commit, patch, overlay, selectors, logs and earlier recovery are retained.
