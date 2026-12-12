# Portal session creation latency

The dominant cost is a filesystem-backed Codex `thread/list` request used to
reconcile creation by working directory. It is performed even for a fresh
session. A read-only reproduction took 98.2115 seconds; the same empty-directory
lookup with `useStateDbOnly: true` took 0.0041 seconds. This explains the reported
roughly 105-second delay. No application changes or deployment were performed.

## Original creation

The newest successful portal receipt is the matching new full-team session,
`2026-10-02-vpsfbot-github-notifications`, attempt 1, gpt-6.1-sol/high.
All times below are UTC. Only metadata was extracted; no conversation content
is copied into this report.

| Event | Time | Seconds after acceptance |
| --- | --- | ---: |
| Receipt accepted | 13:42:56.558441 | 0 |
| CLI request evidence written | 13:42:57.192681 | 0.634 |
| Root thread session timestamp | 13:44:33.894 | 97.336 |
| Team roster created | 13:44:35.374825 | 98.816 |
| Team roster updated with ready members | 13:44:38.754900 | 102.196 |
| Initial user item written to rollout | 13:44:39.819 | 103.261 |
| Creation receipt ready | 13:44:40.104879 | 103.546 |

The root thread did not exist for about 97 seconds: roughly 94% of the original
duration precedes root creation. Root creation through ready took about 6.21
seconds. The roster interval is 3.38 seconds; its three member thread session
timestamps are 13:44:35.452, 13:44:36.553, and 13:44:37.716. The first root
assistant message was persisted at 13:44:46.140, after the receipt became ready.
The long creation delay therefore precedes the root model response.

Earlier successful first-attempt receipts also contain roughly 50–113-second
durations. This is a recurring creation cost, not evidence of a delay introduced
specifically by the latest Codex update. The archive has 3,379 active rollout
files and 79 archived rollout files at observation time; counts can change.

## Live read-only profiling

The probe connected to the already running workspace App Server, reproduced
the discovery requests for an unused directory beneath this investigation,
and returned timings and response sizes. It sent no prompts and did not resume,
create, interrupt, or unload any conversation.

| Operation | Calls | Total time | Returned bytes |
| --- | ---: | ---: | ---: |
| Initialize connection | 1 | 0.0019 s | 200 |
| List loaded threads | 1 | 0.0013 s | 1,528 |
| Default metadata reads of loaded threads | 38 | 0.2387 s | 68,221 |
| Creation's filtered `thread/list` | 1 | **98.2115 s** | **71** |
| Reads with `excludeTurns: true` | 38 | 0.2112 s | 68,228 |
| Database-only listing, empty directory | 1 | **0.0041 s** | 70 |
| Database-only listing, existing session directory | 1 | 0.0073 s | 5,097 |

All 38 default reads returned zero turns. Codex 0.160.0's `thread/read` uses
`includeTurns`, default false, so the initially suspected full-history reads
are not the cause. The `excludeTurns` comparison provides no useful optimization
for these requests. The existing-directory database query returned the expected
root and a member at the requested limit of two; it does not prove complete
recovery correctness or equivalence for stale databases.

The long profiling run passed with exit 0 under the installed operation-only
GPT-6 Luna/low verification watcher. Use the RPC's monotonic duration as timing
evidence; the execution tool's reported elapsed wall duration disagreed with it.
The original 103.55-second creation and the later 98.21-second listing are
different executions, not additive parts of one measured trace.

Private evidence and the probe are retained under
`~/.local/state/dev-workspaces/verification/2026-10-02-portal-creation-latency/`.
The full probe log contains timing metadata only. No extra model-backed session
was created for benchmarking.

## Why the lookup is slow

In the deployed `libexec/dev-session` near line 903, a newly prepared journal
and manifest already say `creating`. That selects `create_portal_thread` with
`recover_creating: true`, including on the first attempt. The CLI's `thread
create` dispatch routes this through
`workspacecodex.Client.RecoverCreatingThreadWithPolicyAndSettingsResolver`.

That method, in `portal/internal/workspacecodex/client.go` near line 118, reads
loaded thread metadata and then calls `ListThreads` with the session directory,
source `vscode`, limit 2, and ascending sort. The codex-web client does not expose
or send `useStateDbOnly` in this request.

In the exact selected Codex 0.160.0 source,
`codex-rs/rollout/src/recorder.rs:list_threads_with_db_fallback` near line 558
performs filesystem-first listing before querying SQLite when database-only
mode is false. This is the normal repair behavior, not just an exception after
a failed database lookup. Its ascending listing near line 1575 collects matching
filesystem pages and sorts them before applying the requested limit. A limit
of two bounds the returned rows, not the effort needed to find them.

`codex-rs/rollout/src/list.rs:build_thread_item` near line 790 parses a rollout
head summary before testing the source and working-directory filters. An empty
new directory therefore requires inspecting unrelated rollout files to prove
there are no matching persisted threads. This work scales with global history.

Codex's `ThreadListParams` contract, in
`codex-rs/app-server-protocol/src/protocol/v2/thread.rs` near line 1433, explicitly
provides `useStateDbOnly` to avoid scanning JSONL rollouts for metadata repair.
The live probe confirms that mode is fast on this deployed service.

An ordinary CLI launch does not perform the portal's global directory-recovery
lookup or initialize this retained three-member team before becoming usable.
The workspace App Server was already running before the slow request; a cold
process launch is not the dominant cost here. CLI startup and portal creation
also have different completion conditions: the portal waits for the initial
request to be durably recorded and the shared session to be ready.

## Recommended work

1. Remove scan-and-repair listing from normal creation. Expose a database-only
   option in codex-web and select it deliberately for an appropriate creation
   lookup, retaining the loaded-thread check for memory-only candidates. Keep
   filesystem repair available for explicit recovery when needed. The measured
   lookup reduction is about 98 seconds; an end-to-end creation under ten
   seconds is a plausible target, not yet a verified result.
2. Separate a proven first start from recovery after a possibly submitted
   `thread/start`. Currently both run directory discovery. A durable attempt
   marker can permit direct creation on the first start and preserve reconciliation
   on retries. Design this with exact thread identity and lost-response recovery,
   rather than simply deleting the recovery checks.
3. Record elapsed time for discovery, root creation, each member bootstrap,
   initial prompt persistence, and final proof. The current receipt collapses
   these into one broad initialization phase, which hid the 98-second lookup.
4. Consider parallel member initialization only after the main bottleneck is
   removed. The original members took about 3.4 seconds, so this has much less
   benefit and adds concurrent recovery complexity.

Database-only listing changes recovery semantics: upstream can return an empty
page if the database is unavailable, and it does not repair missing or stale
rows from rollouts. Do not treat such an empty result as unconditional proof
that creation never happened. An implementation must test lost start responses,
memory-only threads, App Server restart, stale or missing index rows, ambiguous
candidates, interrupted member creation, and retained initial-prompt deduplication.
Keep protocol capability checks and package-generation compatibility explicit.

## Source identity

Deployed runtime:
`/nix/store/9g8wd2fppjgq1bvcwkscsbp5r1wb9yk9-dev-workspace-0.2.0`.
Its exact source is `/nix/store/ixy5qfldl70g35f36la6jw5ayjxcnqh2-source`.
The inspected workspacecodex client file matches the canonical repository's
master object `96ba4d299b08ed19035f53377b6bb8830556a41d`.

Pinned codex-web dependency: `d210d3f7cc93`.
Selected Codex package: 0.160.0, exact source
`/nix/store/kdq60x8qayhgkx6d3zbfdgw1i7dqp9q5-source`.
The latter was restored from the binary cache and retained with an
investigation-owned GC root; no Codex build was performed.
