## Revised review request

Initial independent review of 734c017f1 identified a missing future Cold
recovery path, loss of prior issuer and peer Direct checks, and an unregistered
fixture. The superseded range was never deployed. Review the affected lanes on
the new series below. The unmerged remediation is folded into the runtime commit
and both pins regenerated. The correction diff is in rev-734c017f13/correction.diff.

Before Stop and under stopped custody we pass the exact issuer intervals
and admitted Direct receipts to the target, matching every existing turn
projection, checking interval anchors and failing closed on mismatch.
After a host restart a verified adopted target can use the same check
after the usual settled EOF proof. Prior native app and Cold sources still
use their established gate. The fixture proves denial of incorrect owner
and Direct proofs plus same-package recovery without an Update ID following
new Room and Direct work. Target teamUpdateCheck is a separate host-side
test command because the native credential fixture requires real xattrs
that are unavailable in the build sandbox. No migration.
See replay-quick.log, composer8.log, final.txt, gap8.log, cross8.log,
cross-model8.log, registered3.log and revised.log for updated evidence.
Final measured writer verified all 18 native journals passively.
Prior standalone reviewer retained. No permission to access private data,
run deployment or other sessions. Re-read related packet and reviewer
guidance as necessary. Report findings and history assessment.
