# Delivery acceptance tests final committed-unit review

Base reviewed MAIN5e3b34ab2ac52c11cdb3dd4e8d972005cd617ed5.
Head74d0442e6778fbc894b3023b546cc40397637162, sole-parent one-commit range,
clean worktree confctl-delivery-tests. Only two new test files:
internal/core/delivery_acceptance_test.go118 lines,
internal/core/delivery_commit_linux_test.go471 lines (589 additions).
No application/parser/registry/old Expected/capture/normalizer changes.
No migrations, pin/repeated update streams or obsolete iterations in unit.

User-approved contract: same CLI/options/defaults/actions/known exit behavior
and machine data, human presentation may differ. Test actual effects, avoid
Bash/environment/source ancestry proof or mirroring implementation.
Cases cover help/syntax for currently enabled/partial leaves, defaults/aliases/
--, config filesystem effects, SSH confirmation/stdin/payload/handled failures,
six input mutation paths with REAL disposable Git/index/precommit hooks,
noCommit/noRevision, real editor/default/noeditor/refusal on an owned PTY,
actual real-hook cancellation preserving completed state/index/log and clearing
index.lock, ordinary process+descendant cleanup. Check fixtures are confined,
cannot touch operator state or terminate unrelated processes, and assertions
prove behavior without adding a test framework. Local Linux/x86 acceptance only.
New public command owners add their own actual behavior cases; this is baseline
functional coverage, not all29 acceptance.

Author logs: /tmp/2026-10-09-confctl-delivery-tests-fbtopgp5:
handoff.json (historical staged status), staged-tests.patch and command records.
Final actual head and hooks supersede staged status only, not raw old records.
Go1.26.5, GOTOOLCHAINlocal/offline, owner cache, no final CGO override:
full core/CLI37.237s (core36.030/CLI0.097), vet6.222s; after two assertions
strengthened focused TestDelivery7.973s and vet1.524s, format/whitespace pass.
Root serialized standard Overcommit sign+git commit-F0/666c48, precommit
Nixfmt0/all commit-msg pass with >72col advisories under80; no bypass.
Fixture/setup mistakes corrected normally, no app defect established.

Read mandatory-change-review skill and general/architecture/scope/risk refs,
all four lanes High due actual child/Git/PTY test isolation and host cleanup.
Reviewer0 occupied health; reviewer1 helper. Review directly, no nested agents,
edits/long tests or production commands. Return concrete ranked findings or NO
FINDINGS and residual limits; explicit complete unit history/repeated-stream/
migration conclusion. This is final test-unit review, not full-product readiness.

