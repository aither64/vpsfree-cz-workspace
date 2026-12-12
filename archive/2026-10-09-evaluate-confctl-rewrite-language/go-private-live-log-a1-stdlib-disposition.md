# Live-log A1 stdlib version disposition

Preserve actual core-vet native1/stdversion finding and successful10 focused
tests, failed checked source and raw index/ref preimages. Go1.26.5 executes
synctest, but module minimumgo1.23 makes that API unavailable to ordinary vet
in an unguarded file. No module/compiler/analyzer override or full-file gate.

Select one additional NEW test-only internal/core/live_log_synctest_test.go
with //go:build go1.25, using testing/synctest. Restore live_log_test.go to its
exact reviewed15538B/SHA2569db1cd1a217487fc80b7faa9474fcd1d32199a83377ffa757d4c0e90bb859253,
preserving its current failed/checked uncommitted version before restoration.
Keep production live_log.go exact3318B/f9e6fb3f72ba8cc2294462acb4229d233c90b3b63a37410dbf0f72721d051264.
All ten existing tests stay available on module-minimum Go1.23/1.24; only the
new additional deterministic regression requires Go1.25. The selected declared
Go1.26.5 route runs eleven TestLiveLog groups. Explain this version boundary in
the new test comment and correction handoff; do not claim equal old-tool coverage.

The new TestLiveLogDetachDeterministicQuiescence uses the same requested actual
two Writes/two repeated detachers with independently held/released callbacks,
test-local synctest.Test/Wait, actual membership/inflight/done observations,
both detachers incomplete before any release AND after only first release,
then joined completion after second. No production hook/timing sleep/framework.
Existing weaker test is retained for older module tool compatibility; the new
finite case supplies deterministic coverage under the declared verification
route. Reuse existing small test helpers, no production change or duplicated
test infrastructure.

Re-run the relevant final eleven-group focus after this changed test packaging,
ordinary all-analyzer core vet, exact new-file format and required whitespace/
ordinary owning amend/hooks. Preserve original failed vet; no relabel/replay
of the successful original check as new source evidence. Stage ONLY the new
file once original two files match reviewed source. Final654 rows/651 unchanged
parent entries; all653 reviewed entries stay byte/kind/fullmode/stage exact.
Owning capability now three NEW files, same6fe parent; new source shape is test
packaging only, no API/default/module/platform/compiler/CGO/production behavior.

This replaces the earlier test-file-only correction boundary with the precise
new-file boundary above. Distinct correction packet/evidence/cache preserves
all old receipts/source/head objects. Lead directly verifies requested narrow
test regression under step9, no automatic reviewer rerun. Report if any further
design/boundary change is needed. Other-root/WIP/I2/I3/79393/native/public/
Expected/normalizer/portal/artifact retry/merge/deploy/lifecycle exclusions and
saved identity/settings remain. Session stays open.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
