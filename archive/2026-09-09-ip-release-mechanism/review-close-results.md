# Automatic campaign closure review

Reviewed vpsAdmin e305efe2d223b6371842c3ec1c2a6d3422148442 through
120249b1669f31953b579c5de3a32b52fbaaec09. High risk because closure is persisted
with irreversible IP release. Four fresh standalone read-only Codex reviewers
used gpt-6-astra/xhigh for general, architecture, risk and scope. Native spawn
hit the retained agent-thread limit. No nested reviewers or lifecycle actions.
Transcripts and complete results: /tmp/ip-release-close-review-{general,
architecture,risk,scope}.{log,md}.

General reported Important: the new shared spec helper parsed a UTC database
timestamp as local time. Independently, all 16 failures in the 76-example local
API run came from this assertion (local +0200 versus stored UTC); the other
60 examples, including closed-campaign API authorization, passed. The one-line
fix supplies UTC explicitly. The focused rerun passed all five selected cases (seed47551); the final
commit b6b8137befead5975cac32783eb83fd8ab123471 folds in this correction.
No runtime design change or reviewer rerun is needed for this direct correction.

General and architecture reported Advisory: final confirmations can acquire
address rows before the campaign row, while Close/Keep/Exempt acquire the
campaign first. A concurrent edit may receive a transient deadlock failure.
Accepted for this bounded change: the existing daemon DB transaction retries
such failures, so batch closure, ownership, quotas and claims remain atomic;
a failed API edit rolls back and the caller can refresh/retry. Adding generic
confirmation ordering or new persistent campaign reservations would broaden
the previously reviewed locking protocol. The race is not newly covered by an
integration test. Existing open-state checks serialize final completion versus
new member/admin mutations on the campaign row.

Risk and scope reported no findings. Existing prepared chains and old API
writers lack closure confirmations; this review branch's rollout uses explicit
closure after verifying success. Campaign #1 was reconciled via its existing
Close API action, retaining identical address and attempt histories.

Quick lint, JS syntax and hooks passed. Engine outcome specs initially could
not load missing files in the shared gem directory; an isolated BUNDLE_PATH
run passed all three outcomes (seed52253). The first focused API command
matched zero examples because RSpec escapes -e text; line-selected rerun
confirmed exactly five passing cases. The full Networking/DNS browser integration
passed after the focused correction and review reconciliation: one script and
one example, exit0, 1650.28s overall. Final revisions and hosted results belong
in state.md. All final-head hosted checks passed, including API Specs (27 jobs),
full integration and KB managed runtime. No blocking review finding remains.
