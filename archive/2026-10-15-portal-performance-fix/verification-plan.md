# Verification and rollout acceptance

Final provider CI 38811829533 passed at 52386519. It ran the full Go and
browser/coverage suite, including actual >64 MiB websocket failure isolation
and aggregate history/count regressions. Runtime CI 38812023592 is tied to
12291233; inspect its final result and failure artifacts before accepting.

After independent review resolves Blocking/Important findings, build the exact
composed workspace package, then exact aitherdev generation via the native
prepare adapter. These builds run outside machine claims, under fresh policy
watchers. Stop an unexpected local kernel build and diagnose its missing cache
before proceeding. No kernel change is intended.

Live acceptance uses live-acceptance.py, read-only Unix HTTP requests with the
configured Host header. It checks three activity endpoints, index status and six
older history pages over ten minutes. It records endpoint status/latency, partial
and stale flags (without transcript content), five-minute warmed portal CPU,
error logs, and native/tmux/profile/system identities. Failures require diagnosis
and a justified rerun after changes. Unit/browser/protocol fixtures cover sends,
approvals and notifications; avoid injecting test messages into unrelated live
conversations. Keep the machine reservation through acceptance and retain all
original deployment attempts.

User directed integration/deployment/finish, not version tags or archival.
Use installed integration driver for the four master merges and system/profile
activation. Defer completion/finish until post-deploy acceptance evidence is
written; no predeclared successful acceptance. If another rollout advances the
baseline, rebase owned branches, preserve its source changes, regenerate one
final pin per stream and apply affected-lane review.
