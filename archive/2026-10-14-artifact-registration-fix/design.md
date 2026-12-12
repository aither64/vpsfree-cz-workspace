# Worker admission contention

The retained merge attempt 900eced0-63df-413b-b184-4bc5095909aa
reported `baseline_changed`, no phase, and `session admission is busy`.
Worker#admit! uses nonblocking flocks and raises stale-evidence code 3 on
contention. The scheduler releases admission before dispatch, but its claim
and notification writes wake another iteration that can reacquire admission
before Ruby worker startup. Temporary contention therefore becomes a needless
manual refresh. The shared Git tracking flock has the same misclassification.

Use ordinary blocking flock for the worker's transition, session and shared
Git tracking locks. Keep the existing transition-before-session lock order;
the scheduler never waits for a worker while holding admission. The kernel
wakes the worker when the holder closes/releases its lock. Waiting holds no
ledger mutex, performs no Git or deployment mutation, and keeps the same
attempt, resource claim and immutable approval. After admission, revalidate
owner, claimed attempt, suspension/fences, approval, reservation, snapshot and
machine frontier. Git rechecks remote and local baselines inside its acquired
tracking lock. Genuine changed evidence still returns needs_refresh.

This is a bounded worker change in dev-workspace. No new queue states, request
fields, receipts, ledger formats, retries, polling or scheduler abstractions.
Existing lock holders already hold transition shared before session exclusive;
a worker adds no reversed lock dependency. Each wait belongs to its independent
systemd operation and remains observable as claimed. Cancellation/lifecycle
continue refusing claimed attempts rather than hiding possible effects.

Compatibility: old and new packages read identical state and receipts. Forward
selection keeps independently running predecessor workers supported. Rollback
of code restores the old contention bug; package selection remains forward-only.
No migrations, host module or API changes. Consumer pins select the new worker.
Original artifact-fix heads are first integrated through their existing jobs so
the next changes preserve a concrete merged source boundary and deployed ancestry.

Acceptance: actual held transition, session and Git locks block a worker without
a result or mutation, then the same attempt succeeds after release. Generation,
approval/fence and Git-baseline changes during waiting refuse before mutation.
Quick checks use focused coordinator tests, syntax and diff checks. Final
committed delta receives independent review; one composed package preparation
runs the required suite, and scoped aitherdev preparation reuses unchanged system
closures. Deploy through the existing reservation, verify installed behavior,
merge exact final heads and finish/release with acceptance evidence. No human
review hold or additional approval is requested.
