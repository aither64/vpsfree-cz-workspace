# Deployment assertion wrapper correction v2

SOURCE_READY, superseding ../SOURCE_READY.json. Original v1 artifacts remain
historical and unchanged. Only internal/core/deploy_live_linux_test.go changed.

Restored the original deployLiveFrame(t, transcript, want ...string) signature
as a small t.Helper wrapper over deployLiveFrameRows. That helper owns the only
complete/current-frame parser, selection rule and padding-aware row predicates.
Only bulk/reboot calls needing row predicates use Rows; activation and unchanged
health callers retain the original signature. No health-file or production edit.
No frame/status/token/control/effect/barrier assertions removed or relaxed.

Declared gofmt0/.015s and scoped whitespace0/.009s; complete streams empty.
No compilation, tests/PTYs/vet/race, Nix/build/network or other runtime execution.
Root owns assembled checks. No stage/index/ref/history/lifecycle/delegation action.

SOURCE_READY.json binds original baseline, prior candidate and corrected source
hashes, unchanged index guard and full-index net/inverse patches. The small
wrapper-delta.patch binds v1 to v2; its in-memory preimage reconstruction exactly
matches the historical v1 SHA256. No source snapshots or caches were created.

Session remains OPEN:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
