# Release verification

Exact final sources: runtime2483b4eba6d3388bcbed0659f089f0e6edbe11bf,
configuration29a9589f724829b2b1717a1a26b4d2c3f14165b3 and
workspace37551dcca2fe91c38815782bdbceaa34b9d69dd4. release-heads.json inventories
complete own histories; release-review.md is the retained independent
Astra/xhigh/read-only accepted general/risk follow-up. No findings, obsolete own
commits, redundant own pins or migrations. Both runtime patches remain equivalent
to the original all-lane reviewed implementation. The supported Codex/menu bases
are integrated; parent SSH recheck confirmed actual remote default heads equal
those bases and all feature refs match exact own heads after final review.

The final workspace change is a clean rebase over exactly15 tracking-only work/
paths. Own pin patch is equal; flake contents and recursive runtime graph remain
equal. See final-workspace-tracking-range-diff.txt and scope.json. No application
or configuration change accompanied that final workspace refresh.

Full fresh verification passed at unchanged runtime2483/config29a and earlier
workspace319d: focused request boolean/rejection/template checks, packaged app/
deployment contract, exact aitherdev build, Chromium saved-request recovery/copy/
accessibility/layout at desktop and375px, and CI38946059712. See preserved
menu-baseline-verification.md and result/phase logs. Desktop/narrow screenshots
were visually inspected; copy icon spacing and narrow layout are correct.

Fresh final package-only utility ran verify-release-package.py at workspace3755
and returned exit0 in88 seconds. Both exact application and packaged deployment
contract passed and their outputs are rooted. See release-package-batch.log/status,
release-package-build.log/status, release-package-watch-result.md and
release-built-artifacts.json. Unchanged runtime/host/browser/CI checks were not
repeated. Earlier unrooted no-link output absence does not serve as artifact reuse.

Verification is scoped: the broader creation browser fixture's pre-existing
empty-model expectation remains in verification.md; the focused fixture uses
actual shipped assets and pinned provider. Initial failed native sandbox setup
ran no test; its parent-diagnosed correction and successful fresh worker are
preserved separately. No hook bypass or unexpected local kernel build.

System/profile activation and live acceptance are pending. Fresh snapshots will
replace the two old queued snapshots in their existing jobs, profile first then
system while retaining system-before-profile execution. The user subsequently
authorized merging the fix after deployment; that authorization does not claim
that activation, live verification or integration has already occurred.
