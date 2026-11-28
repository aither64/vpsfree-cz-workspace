# Tool-driven observer final review

## Findings

**Important — retries of pre-v3 requests lose their original policy identity.**
Runtime commit `30411e02`,
`portal/internal/web/progress_observer.go:428–443`, removes the v2 scheduled-turn
policy substitution from `sendProgressCheck`. In released `f8b94441`, a member
whose saved instructions were the original v1 stock text submitted a v2 check
with the released v2 inspection policy, while retaining v1 in its roster.
If that request remains prepared/uncertain across upgrade, the existing pending
path retries it before any stock refresh (`:307–312`). It now sends the same
ID/message with the roster's v1 policy instead of the original v2 policy.

The pinned codex-web `8b60554bc10c` submission ledger includes turn options in
request identity (`codex/client.go:2779–2785` and `:2813–2818`), so it rejects
this retry with `message identity was reused for another action`. With no native
turn to discover, the retained pending request cannot finish or be replaced,
and the observer remains unavailable. Keeping pre-v3 result parsing alone does
not preserve this supported upgrade path.

Preserve the released effective policy/options when retrying those pending v2
requests, using the historical v2 policy or existing retained-options facility;
do not refresh or rewrite their identity. Keep the compact v3 path unchanged.
Add one focused regression for a request prepared under the released original-
stock/v2 policy, then retried after upgrade. No new migration framework is needed.

No Blocking findings or other Important findings identified.

## Scope and compatibility

The implementation fits the requested reduction: +325/-382 across ten runtime
files, replacing copied records/Git evidence machinery with source locations,
existing activity totals and targeted tools. The old Git helper/tests are
removed without remaining references. The narrow reload addresses the concrete
warm-resume policy limitation; there is no general policy migration or new
evidence framework. Workspace policy/docs and mechanical pins remain separate.

The refresh is gated behind active development or explicit Check now, no pending
scheduled request and an idle observer. It holds existing session/roster locks
and retry admission, uses the pinned idle/submission checks, requires the same
thread/cwd and `notLoaded`, and persists the stock instructions only after resume
succeeds. Exact v1/v2 stock matches are handled; custom policy and model/effort
remain retained. Failed refresh leaves the old roster policy available for retry.
The v3 completeness-gate removal matches the accepted contract. The finding
above is the remaining pre-v3 submission-compatibility gap.

## Complete history and pins

- Runtime `f8b94441a6b5066973a72284955b793b301c60ac` →
  `30411e02ffedd769e95ec3666ea0b91aa3c84f7a`: one functional commit containing
  behavior, focused tests, removal of replaced helpers and feature docs.
- Workspace `0278f46318398c15d14759e1c6d9e9ac05b4ab5a` →
  `de4a6fe0697a615bbeb2632bac4bb23474a33bd4`: policy/docs commit
  `d2ec7f2a463a7db99a1f3b066de5d80c6548e86a`, then one runtime pin.
  Also checked the baseline above remote merge base `df4eeb633`: `0278f4631`
  changes only archive/tracking paths, not feature behavior.
- Configuration `45334601b2da0a5aec7f2310fe112f54d29a4059` →
  `2d919470ad3c4091a5c853b5676c06290784eafe`: one generated confctl lock update.
  Both consumers select runtime `30411e02`; extension, native Codex and unrelated
  inputs remain unchanged.

**No obsolete unmerged approaches or fixup commits remain. No migrations in any
repository. No repeated unmerged update streams:** each consumer has one final
runtime selection. Earlier merged/released history remains intact. Optional
private schema-1 fields are tolerated; no lifecycle/public schema change is
introduced.

## Verification and identity

Read the packet, plan/design, applicable shared/repository instructions and
procedures, mandatory-review skill and all four lane references. Reviewed the
complete committed ranges, adjacent scheduling/retry/recovery code and the
actual pinned codex-web idle/options contracts. Worktrees are clean. Independently
ran whitespace checks; reviewed the reported focused checks without repeating
them. No source edits, long checks or nested agents were used.

Native cold-reload/tool-use acceptance and composed verification are still
pending. The native check should use an existing loaded observer under normal
portal activity observation, prove effective new policy and an actual file read,
and preserve the same history/settings. The later concurrent deployment baseline
is outside this review; this report covers the exact ranges above.

Reviewer remains `/root/delivery_review`. Verified native thread
`01a178ec-df47-7c62-aa1a-f8b0ea2ed725` through its App Server read and own rollout
metadata. Current native turn `01a17967-ef31-7223-aa77-49735b9a7104` records actual
model `gpt-6.1-sol`, effort `xhigh`. High risk: retained native policy reload and
pending-submission compatibility. Lanes: general, architecture/repetition,
scope/proportionality and risk/compatibility.
