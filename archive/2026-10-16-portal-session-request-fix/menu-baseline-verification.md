# Verification on the deployed menu baseline

Exact sources: runtime2483b4eba6d3388bcbed0659f089f0e6edbe11bf,
configuration29a9589f724829b2b1717a1a26b4d2c3f14165b3 and
workspace319d7a8e03c57a895218464727d5ee7ef483088e. See menu-baseline-heads.json.
Retained independent Astra/xhigh/read-only review passed with no findings,
clean own/full histories, one own pin per consumer and no migrations.
See menu-baseline-review.md and menu-baseline-runtime-range-diff.txt.

Focused request-notification, rejection and saved-text/template checks passed.
Matching lock/deployment contract passed at2483b4eb. Fresh Luna/low utility
01a145f4-8362-74d0-823b-668d84866533 ran verify-menu-baseline.py once, exit0,
about8m42s. Package, packaged deployment contract, exact aitherdev host,
focused Chromium recovery/copy/accessibility/layout checks at desktop and375px,
and exact runtime CI38946059712 all passed. See menu-baseline-*-build.log/status,
menu-baseline-creation-browser.log/status, menu-baseline-ci.log/status,
menu-baseline-verification-batch.log/status and menu-baseline-verification-result.md.
Package and browser tools have explicit session-owned output roots. New
screenshots are retained under menu-baseline-browser/. No process remains.

One initial utility setup stopped before any command: a writable daemon-socket
root prevented bwrap from creating its sentinel. The parent removed that
unnecessary directory, retained required network/user GC-root access and used a
fresh worker. sandbox-refusal-* retains this environmental refusal. No source
check failed in it and no project source or hook bypass was used.

Prior focused acceptance covers intentionally omitted/true/false notification
preferences, replay/conflicts, unknown/malformed/duplicate fields, copy success
and failure, and separate-request recovery. The broader browser fixture's
pre-existing empty-model expectation remains documented in verification.md;
this focused fixture uses actual shipped assets and pinned provider.

System/profile activation and live acceptance are pending. Workspace alone is
now refreshed over the preceding owner's certified tracking-only final source;
its new exact package/contract build is separate release evidence. Runtime and
configuration are unchanged from these exact tested revisions. This record is
preserved, not a claim that another workspace revision was built here.
