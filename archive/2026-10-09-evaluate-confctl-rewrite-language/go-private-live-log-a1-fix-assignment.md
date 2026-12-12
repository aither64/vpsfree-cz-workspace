# Direct live-log A1 test correction

Implementer4 owns ONLY live_log_test.go correction in its existing isolated
clean6b16566456b1fe98f0ec858510b5b8e8990b30a0/treeef6dd96 source root.
The actual reviewed tree is ef6dd96dfa52243b069808cd7a2368e79c90a0f8;
sole parent remains6fe98ee44564c527b419ea0067f9a8246752740a.
Read COMPLETE go-private-live-log-review.md/native/disposition, prior source
assignment/design/lead packet and all applicable current guidance. Concurrent
Git/lifecycle/verification guidance changes were reread, not historical equality.
Saved imp4 Sol/xhigh/workspace_write/no overrides or delegation.

Lead selects reviewer1 Advisory A1's narrow correction rather than retaining
the regression gap. Production source was found sound; live_log.go must remain
exact3318B/SHA256f9e6fb3f72ba8cc2294462acb4229d233c90b3b63a37410dbf0f72721d051264.
No other inherited source/consumer/doc/API/native changes. This is test-only
mandatory-review step9, not a new production design or review rerun.

Strengthen TestLiveLogDetachQuiescesEveryAdmittedWrite with a TEST-LOCAL
testing/synctest.Test bubble and synctest.Wait, supported by declared Go1.26.5.
Do not add a production scheduling hook, worker, framework, time.Sleep or timing
assumption. Two real Writes must enter the same actual reader and block on
independent channel releases. Start two calls to the actual detach. With both
callbacks still held, Wait establishes durable blocking; assert inactive
membership/two admissions/done still open and neither detacher completed.
Release only the first callback; Wait again, assert one admission remains,
done still open and BOTH repeated detachers incomplete. Only then release the
second callback, join all Writes/detachers and verify identical completion,
membership removal/repeated idempotence/no later callback. Preserve raw count/
error/no borrowed mutation checks as applicable. Do not manually mark inactive
or bypass actual Attach/detach. Keep channel/result ownership race-free.

Run only meaningful existing ten TestLiveLog groups after correction under
same declared Go/local/defaultCGO/offline/own caches/explicit DEVNULL/separate
raw argv/env/CWD/status contract; affected core vet, gofmt exact test file,
staged/unit/full-range whitespace and ordinary hooks. No unrelated UI regression
replay; production/UI/primitive source is exact. No native/clock/timer/provider/
TTY/child/network/race/fullmodule/long check or historical Expected/normalizer
change. Preserve actual failures/source preimages before any correction.

Use DISTINCT /tmp/2026-10-09-evaluate-confctl-rewrite-language-live-log-a1-implementer4-v1
for new packet/recorder/cache output; keep complete old source/check/release/
manifest/report/6b16566 object unchanged. Amend only owning live-log commit with
ordinary hooked commit-F; same parent, no fixup or extra implementation. Keep
source653/protected651 and production exact, only test differs from reviewed
head. All two-path source/kind/fullmode/blob/stage/raw metadata/config/hooks/
provider/input guards, actual focused check/hook/failure/new full-index unit/
inverse/full/history and old-to-new correction diff remain reviewable.

Return clean SOURCE_READY correction then hold source/index/ref. Lead verifies
the exact requested regression directly under step9; no automatic reviewer
rerun. If stdlib route unavailable or materially different scope required,
report the concrete issue without tool/model/effort/permission fallback.
No other root/WIP/LT-TERM/prompt/Basic/gendata/I2/I3/79393/sharedtracking/portal/
artifact retry/push/merge/deploy/default/lifecycle action. No native/public/
product/full29 readiness follows; session open.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
