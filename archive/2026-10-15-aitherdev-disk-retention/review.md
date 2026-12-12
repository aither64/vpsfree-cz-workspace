# Independent final review

Reviewer: /root/retention_review; catalog fallback gpt-6-astra/xhigh, read-only.
Frozen reviewed heads and full histories: see review-packet.md.
Lanes: general, architecture, scope, risk. Risk high.

- Blocking: admission expiry was applied during worker snapshot validation.
  Fix: freshness only at admission; live job references permit approval/refresh.
  New actual worker regression after lease expiry passes; existing refreshed
  history/stale merge regressions pass.
- Important: integration preparation consumers bypassed preparation exclusion
  and their journal did not retain hook artifact IDs. Fix in progress: collector
  nonblockingly takes each existing driver lock across sweep; unfinished journal
  source heads retain matching sealed hook artifacts. New concurrent regression.
  This lock/reference change receives affected-lane follow-up review.
- Important: successful os-test result expected_success omitted. Added it and
  coverage of all four native terminal results; 12 tests pass.
- Advisory: integration scratch directories and owner-keyed notification roots
  remain retained. Accepted limited scope: document both layouts and retain a
  follow-up rather than add another collector to this rollout.

Reviewer explicitly concluded no obsolete history or redundant repeated-pin
stream remains, no database/ledger migrations and no transitional lineage.
Both consumers match the runtime; extension and unrelated inputs unchanged.
Documentation ownership is appropriate; software rollback cannot restore deleted
payloads. No long checks or deployment were performed by the reviewer.

## Committed remediation review accepted

Same reviewer /root/retention_review, gpt-6-astra/xhigh: no new Blocking or
Important findings; all three required fixes resolved. Independently ran 2 tests
/ 9 assertions for integration lock/dependency retention and worker execution
after expiry. Final heads runtime 2deb7d73a124dafa3d57b430ae7aeaa76429f4d1,
configuration 985d08f47966bfc26fcebd196582173cfc770a16, workspace
de2aab8f0eaa339b541d01c1416a16d6633ea1a8. Whole histories consolidated,
no obsolete approaches/redundant pin streams/migrations, consumer selections
match and unrelated inputs preserved. Long-check gate clear.

## Narrow verification fixture correction

The packaged Python check used Nix TMPDIR=/build, outside the helper’s deliberate
/tmp scope. The only final post-review source delta is tests/nix-store-cleanup.py
TemporaryDirectory(dir='/tmp'). Production code and pins unchanged. Lead directly
inspected the one-line delta; packaged check now passes all 12 tests. This is a
narrow test-fixture remediation under review workflow step 9, not a new design.
Folded into its owning configuration commit, preserving the two-commit series.
