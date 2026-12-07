# Codex 0.174 second narrow closure

**PASS — the sole remaining Important is closed. No Blocking, Important or Advisory findings remain in this affected scope.**

## Correction inspected

DW `992572388b47dc5181cf29aa653dfff093128e0b..a3de640ca8bfa68f474c4c956f30b058a1e13048` changes only `portal/cmd/workspace-portal/team_reporting_native_integration_test.go`. The fixture no longer expects the production `ReadThreadSettings` API to supply collaboration mode. It retains that API's model/effort checks and separately checks the actual saved mode using the existing validated `thread/read` rollout path, before resume/settings overrides.

The private reader follows pinned CW7e79's `codex/timestamps.go` semantics directly: canonical absolute path; opened-file regular-file check; stat-bounded read; the same 64 MiB suffix, partial-first-record discard and scanner limit; malformed/unrelated record skipping; latest nonempty mode of at most 1,024 bytes from `turn_context` or `thread_settings_applied`; refusal on read/scan failure or no accepted mode. Ordering and bounds match the owning parser. It introduces no production API or behavior change.

The focused parser fixture exercises malformed input, a turn-context value superseded by a settings-applied value, and an unrelated later record that cannot overwrite it. Supplied parser PASS (0.049s) and exact-native fixture compile-only PASS (0.051s, no native tests run) match this changed scope. Unexercised filesystem/suffix cases were inspected against the canonical implementation; no additional test execution was performed for review.

The additive diff preserves the previously inspected distinct histories, saved project/provider/model/effort, exact durable receipts, ordered held queue, reconnect/restart/fork assertions, reporting/deduplication/ownership checks and separate copied old-version home/receipt snapshot with its no-downgrade limitation. No assertion was weakened to bypass the reported failure.

## Identities and dependent composition

Packet SHA-256 independently matched `39f9093aea0fb9943275eb5bbd9259fb1ef514acd59eec63c1219f485060628d`. Exact parents, heads, trees, additive patch hashes and clean worktrees/indexes matched the packet:

| Repository | Exact additive range | Head tree |
| --- | --- | --- |
| DW | `992572388b47dc5181cf29aa653dfff093128e0b` → `a3de640ca8bfa68f474c4c956f30b058a1e13048` | `e94b2e0ec35c7a455e7474bd6f03a2b939f2039b` |
| configuration | `f08ff16d0439addabba3d1a38818f9ecf6bc84e9` → `d13c9a01f879d80ce12bdf99920989f451437a59` | `660ae25f2c6b29585697b9741ae593dee7cba831` |
| workspace | `f7fd743b9215673a216e77b77e51326f5c5b5d67` → `f06cbc29d72574cf16a2dfe4ad07631f8481eeaf` | `51c25c3874b7855ac299af7449310a33cf3e47c8` |

Configuration and workspace are mechanical exact-DWa3de pin successors, agreeing on NAR `sha256-OnvTkPzZUVPMSYkCD9WRRQvMcRnuaopw8gYn6Zi22dc=`. Their complete additive diffs change only that runtime revision/NAR/timestamp and the workspace's corresponding declared URL. CW7e79, Numtide08b7, Go pseudo-version/sum, vendor hash, extension39470 and configuration semantics are preserved. No migrations, format/schema/API or production changes were added. Existing documentation remains accurate; this private fixture correction needs no public guide update.

## History and remaining gates

The reported pre-integration consolidation is the **only remaining source/history readiness action**: fold the two additive test corrections into the owning unmerged DW update and consolidate each dependent exact-pin stream, then bind the resulting final identities and retain review/evidence equivalence. The current additive remediation history is not treated as a source defect. No obsolete alternate implementation or transitional persisted-data migration remains.

This PASS closes source review; it does not certify native migration or deployment. The planned long exact-native/package/naming/maintenance acceptance, final app/system builds and actual activation/canaries remain pending. The accepted live 0.172/profile341 baseline is unchanged; no fresh live-state claim is made.

Retained independent reviewer0, saved `gpt-6.1-sol/xhigh/read_only`, thread `01a23733-d37f-74d2-9243-b19659110cb5`; no overrides, source authorship or nested agents. Mandatory-review instructions and affected lanes applied directly. Unchanged all-four conclusions are reused only at their proven scope from [the original review](review-codex-0174.md) and [first closure](review-codex-0174-closure-99257238.md). Only read-only source/Git/hash inspection and this report write were performed; no tests/build/eval/CI/native/provider/deploy/live actions were run.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/
