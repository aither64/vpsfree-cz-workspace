SOURCE_READY — two test files, detached base 9a4bf228c96beb9449928ec8a5f7b0c6bf6609f7

Only internal/core/test_connection_test.go and internal/kexecnetboot/child_test.go changed. Index bytes and HEAD remain unchanged. No staging, refs, commit, publishing, original assembly/config change, lifecycle, or migrations.

Adapter failure: native callback partitions can differ. Existing raw aggregate stdout/stderr, exit7 and waitErr assertions remain verbatim. The test observes actual serialized native writer records and compares their join against file bytes; it requires one Running identity, every output record's exact matching id/tab/LF, full FIFO stdout/stderr byte conservation, and one same-id Finished after all output with failed exit7. The finite offset oracle permits only exact framing of positive chunks, including the single terminal LF removed by production. Seventeen literal cases cover whole/split/interior/LF-only/both-stream interleaving and missing/extra/reordered/foreign-id/malformed frames. These cases validate the oracle; the actual adapter supplies the real callback frames. Missing-command error and no extra Finished assertions remain verbatim.

Hosted signal failure: self-Kill success can precede actual SIGTERM delivery. The fixture ignored Kill error and raced delivery with os.Exit31, matching hosted exit31. The patch checks Kill failure and loops in syscall.Pause after a successful send. It contains no explicit successful exit or sleep, and the parent's actual signaled/SIGTERM assertion stays verbatim. No other same pattern occurred in the owned file.

Checks executed: declared Go1.26.5 gofmt -w, zero-diff gofmt -d readback, git diff --check: all native0 with empty separate streams. Supporting read-only git guards/diffs native0. No Go compile/test/vet, race, package/build/CI/PTY/runtime/network run. Prior package/hosted failure evidence is unchanged. Root must choose focused checks before integration/commit and affected independent review; full acceptance remains pending.

Suggested focused selectors for root authorization:
- ./internal/core: ^TestTestConnection(AdapterLog(FrameConservation|AndFullCapture)|Capture(Reads|FileCopyDispatch))$
- ./internal/kexecnetboot: ^Test(DirectFakeChildLiteralDescriptorsExitSignal|OwnedFakeChildCancellationJoinsWaiter)$ (children independently invoke TestFakeKexecChild)
These are suggestions only; no test selector was executed here.

Artifacts: exact preimages/postimages and their JSON hashes/modes, full-index/binary fix.patch and inverse.patch, separate stdout/stderr/status/argv/CWD/durations for static checks and scoped git guards, selected declared environment. No public documentation update is useful for these test-only corrections; nearby comments preserve the relevant invariants. Root owns state/portal/review/commit.

Session remains open: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
