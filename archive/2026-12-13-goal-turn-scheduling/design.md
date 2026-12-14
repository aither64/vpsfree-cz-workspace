# Lead cost and queued input across sessions

Approved design, 13 December 2026. Target the amount of work the lead
repeats and the time a user waits for a decision. A goal can legitimately
span many hours. The useful unit of comparison is a finished task of the
same quality, including all workers and recovery.

## What the measurements support

The goal counter covers work toward the goal. Codex counts uncached input
plus output. Separately created workspace members have their own usage.
Their messages and the lead's response to them contribute to lead costs.
An objective update is a small part of this activity. See the
[accounting function](https://github.com/openai/codex/blob/8703d32bd0ea5cf26768859a3dd476df906ba053/codex-rs/ext/goal/src/accounting.rs#L551-L575)
and [workspace policy](https://github.com/aither64/dev-workspace/blob/3ef0edf7ffd0244c6123289f5d0aab1367e0978c/docs/automatic-goals.md#native-and-tool-boundaries).

For the reported integration workload, use the fixed UTC interval
12 December 14:39:41 through 13 December 14:26:00. This was part of one
continuous lead turn.

| Observation | Result |
| --- | ---: |
| Model responses by distinct response ID | 5,226 |
| Lead uncached input and output in those records | 7,786,923 and 1,040,271 tokens |
| Context compactions | 30 |
| Team reports, including 601 after the queued message | 1,212 |
| Tool submissions containing a goal read | 52 |
| Completed workspace objective amendments | 3 |
| Tool result text, including mixed calls | 21.25 MB |
| Of that, returns over 10,000 bytes each | 14.89 MB across 700 returns |
| Of the total, returns from submissions containing a goal read | 0.31 MB |
| Incoming team report text | 2.64 MB |

These are UTF-8 bytes of recorded text, before estimating any token or cache
effects. The two tool subsets overlap. A mixed submission can return a goal
along with other data. The figures describe context volume. They cannot
attribute downstream reasoning, tool choices or total cost to one cause.
The 52 reads cover the long turn. The earlier 91 covered the goal from its
creation on 11 December. A completed amendment count covers only the
workspace tool. Direct native changes can also appear in goal history.

Replaying the earlier 15-minute or 64-response cutoff against these
timestamps would split the observed response stream into 102 pieces.
The replay keeps all 5,226 responses. Real resumption can change behavior,
cache reuse and latency. It gives no evidence that enforcing periodic turn
ends saves money. A separate sample of 1,176 completed December turns in
29 other lead threads included 31 turns lasting at least an hour. All 31
received team input. Longer turns also have more opportunity to receive it.
This sample gives no causal estimate for removing reports.

## First version

### Bound repeated work at its source

1. Give each delegate a coherent package through diagnosis, edits, checks,
   evidence and follow-up fixes. Return a decision or a result once. Avoid
   a fresh lead assignment for every command, acknowledgement or wait.
2. Keep the current decision, revision, owner, blocker and next action
   together at the top of the existing state record. Link the evidence.
   On normal progress read only the changed section and the relevant
   evidence. After compaction, recover from that section and the user's
   constraints. Open full records when scope, conflicts or acceptance require
   them. Use narrow queries and explicit output limits for large logs.
3. Preserve the required live roster and authority checks. A compact view
   should return only the fields needed for allocation, with full settings
   on demand. Never reuse stale access, capacity or approval decisions.
4. Let the lead apply goal maintenance in its current response. A new task
   or a user change in scope can require a goal write. A report, reminder
   or monitor event supplies work context. Read the goal on a relevant
   user follow-up, genuine uncertainty after recovery, or write conflict.
   Avoid recurring read-and-rewrite passes. Keep native completion, Stop,
   Resume, budget and accounting rules. The policy relies on model judgment.
   A reliable user-only write restriction would need origin binding across
   clients and native tools. A text prefix cannot supply that proof.

### Use the same reporting rule with goals on or off

Keep the existing direct delivery and retry receipts for results, decisions,
conflicts and blockers. The sender includes what changed, the exact revision
or evidence reference, and what the lead must do. Leave routine intermediate
progress in the worker's existing record. A failed test the worker can fix
stays with that worker. A dependency requiring another owner goes to the lead
immediately. A final result always gets an explicit report, even when the
lead appears busy. Older free-form reports still reach the lead directly.

This avoids introducing a second queue or relying on a receiver to poll.
A delivery receipt means accepted. The lead still confirms the result before
reassigning the worker. Use existing durable monitors when the lead can
safely hand off a long wait. Keep a live owner for waits that depend on the
current turn. A native active goal may continue as soon as the lead goes
idle. Ending a turn to wait is safe only with a proven wake and deferral
mechanism. The installed API does not provide both for arbitrary dependencies.

### Make waiting user input visible to the running lead

Keep immediate steering and FIFO follow-ups distinct. For the first version,
trial a single advisory notice when the oldest queued request has waited two
minutes during an eligible active turn. Two minutes is a tunable experiment.
Use a server-side queue change and a deadline for that thread, with bounded
reconciliation after restart. Avoid transcript scans or browser timers.

- Recheck that the queue still has a head, that this exact thread and turn
  are active and that execution is allowed. Honor user and approval waits,
  Stop, recovery holds and provider transitions. Respect goal pause and
  limits. Never resume work to send the notice.
- Send only a scheduling hint through the adapter's conditional steer. For
  example, “A user follow-up is queued. Finish the current safe unit and
  hand back control before taking on another package.” Keep the user's
  text, attachments, order and ID exclusively in the native queue. Limit
  the notice to one per active turn, even if the queue head changes.
- Acknowledge a pending operation or preserve its recovery owner. End the
  turn at a natural boundary when unfinished work can continue safely.
  An idle goal can continue later. In a session without guaranteed
  continuation, preserve ownership of unfinished user work. Never claim
  completion to force a handoff. New team reports cannot reset the timer.
- Persist the notice identity and outcome through the existing submission
  mechanism. A connection loss calls for receipt reconciliation. A stale
  notice can never carry or deliver a canceled user request. Keep the queue
  age and waiting reason visible if the lead cannot yield. Measure actual
  delivery by the original queued message's appearance in a turn.

Codex 0.175.0 supports conditional steering, interruption and native queuing.
It exposes no operation for a clean yield at a tool boundary. The notice
can shorten waits, with no hard deadline. A guaranteed handoff requires
native support for draining running tools, preserving pending input and
prioritizing queued work before automatic continuation. An interrupt can
cancel running operations. Replaying a queue entry as a steer can duplicate
work. Both are excluded from this design.

Use a shared delivery contract and expose exact-turn notices only on
adapters that support them. The portal owns the decision and the backend
owns its wire format. Other adapters keep their normal queue and timing
display. Preserve existing client IDs and accepted deliveries across
upgrades. Start with a disabled rollout flag, then trial on selected
sessions. Disable new notices before rollback and reconcile outstanding
receipts using the issuing version. Retained team prompts and goal policies
need their supported refresh path. Updating a catalog alone affects future
selections. Keep the selected native package and normal release path.

## Validation before rollout

1. Replay identical solo and multi-member tasks with goals enabled and
   disabled. Compare baseline, smaller context and fewer handoffs, then add
   queue notices independently. Include a large report burst, a real
   blocker, a failed check, a late result and a quiet period. Check that a
   dependency-only wait cannot loop or strand the lead.
2. Use disposable App Server and portal state. Race a user queue entry with
   a report, turn completion, queue deletion, Stop, a provider change and
   restart after a lost acknowledgement. Require one delivery per original
   accepted request, FIFO within the queue, no lost actionable reports,
   no wake under a hold and at most one notice per eligible turn. Include a
   long tool and an approval wait. A notice receipt alone fails the latency
   test.
3. Compare median and p95 enqueue-to-consumption time, blocker-to-action
   time, lead and team uncached input, cached input, output, compactions,
   duration and rework per completed task. Keep model, effort, prompt,
   tool fixtures and quality criteria matched. Check actual provider cost
   when pricing is available. Reject reductions bought with missed work,
   shifted worker cost or worse delivery. For an enforceable latency
   guarantee, require the native handoff and validate it separately.

The replay and schema inspection are complete. The [verification record](state.md)
distinguishes disposable native tests from paired trials with real models.
The latter remain necessary before claiming cost or latency improvements.


## Implementation boundaries

The user approved implementation. The lead owns both worktrees. Use the
existing CLI list result after validation for the projection, the goal
and team tool descriptions for policy, and the workspace rules for package
ownership and smaller reads. Preserve the full output and old receipts.
The portal owns the timer, the backend owns the native request and durable
retry evidence. Reuse existing activity watches, admission locks and the
submission implementation. The installed queue exposes IDs and order but
no creation time. Use first observation as a lower bound. Restrict the
trial to explicitly configured lead identities. Other providers keep the
existing delivery behavior. Test in isolation before any deployment.


## Review adjustments

The shared observer's raw event hook copies notification bodies before
filtering. Use the existing activity summary and queue mutation completion
instead. Ignore browser refreshes. Observe at worker startup and recheck
the current head and turn before delivery. A change made through another
client can remain unseen until a subsequent check. The same head and turn
keep their original observed time across brief disconnections. A worker
restart begins a new observation.

Keep the advisory database separate under the existing submissions tree.
The ordinary package compatibility check covers it. Give admission and
the SDK's receipt reconciliation a shared 500 ms context budget. After
disabling reminders there is no further reconciliation. Unresolved hints
can remain in their own store without blocking actual input.
