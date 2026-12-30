# Fresh preparation 3d509a62 — bounded direct execution diagnosis

2026-12-30 21:41–21:43Z, implementer0. Operation
`3d509a62-0c71-4370-b97e-8f922313482d`, service
`4595bee6-3307-5c36-9a06-a4018cd78cb1`.

## Result

The preparation argv **did not execute under the accepted, reverified serving
contract**. Preserve this operation's outcome as **INCOMPLETE**, not passed or a
command failure. Whether the service CLI itself was invoked, and the concrete
pre-admission cause, remain unknown. No replay or new monitor chain is proposed.

Exact actual-runtime record: Created21:38:19.019537080Z,
Launch21:38:19.803908337Z, Started/Observed/LastPoll all zero,
Finished21:40:21.342047276Z, terminal incomplete elapsed0/stopped reporting.
Launch is intent, not execution proof. These are stored UTC timestamps; lead's
terminal notification time21:40:25Z is not substituted for stored Finished.

## Evidence

- Fresh direct runtime anchor: UID1000/PID1031190/start352045635,
  mnt4026531832, verified before and after retention. Observer stayed3737.
- `original-monitor.json` and `original-session-services.json` are copies of
  the exact original runtime regular files. `origin.json` records paths,
  metadata and hashes. Original operation and registry were not modified.
- Fresh live serve3345357 UID1000/start525245417/mnt1832/executable n814p1,
  SHA256 bee206e3cd28edcb1fba342b7e20f1fb375966c064cf17d15d3671396e694691,
  matches the accepted contract binding. Actual serving unit still has MainPID
  3345357 and start2026-12-30T17:07:37Z, before this preparation.
- Full serving/source/sibling dev-session write-before-systemd and
  persist-Started/Observed-before-argv proof remains in accepted prior packet
  `../footer-fix-preparation-diagnosis.20261230T213142Z/`, manifest SHA256
  c5559fbc73c10404adc38a01c7254980aa7380da62906add11a1cee31966bc45.
  This diagnosis did not repeat broad contract investigation.
- Actual runtime registry remains revision69 with13 retained resources and no
  exact4595bee6 row. Both user/system manager exact-unit queries report
  not-found/inactive/MainPID0/no start-exit timestamps. Exact runtime user-journal
  query has no entries; exact original command log absent. No actual runtime
  vm-footer-fix-preparation directory exists. Fresh sameUID candidate scan is
  empty, including this operation/service, preparation, Nix eval/instantiate and
  QEMU names. These observations support current quiescence, not nonexecution
  by absence alone. The verified execution fence provides that conclusion.

## Scope and next dependency

No source/index/launcher edits, builds, root registration, preparation or VM
launch/retry, observer wrapper, namespace entry or cleanup. Source remains frozen
at ee309daa82ec4e3a3a783c562c4ebb1582a0d778 as instructed; unchanged315/0 and
zero-finding review are not rerun. No product, pin, schema, history or migration
change. Actual installed-client gate/full parent/PTY pass and publication remain
outstanding; no readiness claim.

Architect0 owns the parallel <=5min read-only supported fallback assessment.
Lead alone decides/submits a proven exact unchanged-preparation route. Both
incomplete operations remain preserved; no further blind monitor retry. Actual
exit0, mnt1832, exact roots and23-build-plan receipt remain required before any
VM/launcher decision. Same-package downstream receipt/diagnosis ownership stays
with implementer0.
