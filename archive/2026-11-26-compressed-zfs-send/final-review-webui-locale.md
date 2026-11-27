# Affected-lane review: WebUI locale-state correction

Decision: **no findings**. The final four-script WebUI VM check may proceed.
This review does not claim that the corrected browser behavior has run and does
not authorize merge or deployment.

## Identity and scope

- Session: `2026-11-26-compressed-zfs-send`.
- Reviewer: retained independent `reviewer0`, thread
  `01a2199d-b509-76d0-9b75-da59e8c817ca`, purpose `review`, read-only,
  `gpt-daybreak-blue-latest`/xhigh from the authoritative current roster. No
  model, effort or access override was used.
- Risk: low. The delta is a reversible test-only fixture-isolation change with
  no production, security, persisted product-state, public-contract or
  destructive behavior.
- Lanes: general and architecture/repetition. Prior full-lane conclusions remain
  applicable to unchanged compressed-send content.
- Affected delta:
  `cc494afeca6757a7cafb7476271e0342e7347b1b..12f02d1f0b9d941212b8282ad10684cb842fbcc0`.
- Complete final vpsAdmin range:
  `99207a8dcd92f5907c52dbc99af52b30aa7ecac1..12f02d1f0b9d941212b8282ad10684cb842fbcc0`.

## Findings

- Blocking: none.
- Important: none.
- Advisory: none.

## Assessment

In `tests/playwright/webui/specs/storage-backup-export.spec.cjs`, the
locale-mutating administrator case now owns its cleanup. After login it enters a
`try`, preserves both English and Czech variants and their content/form/scope
assertions, and restores `en_US.utf8` before strict logout in `finally`. The
file-local language helper uses the established Playwright pattern: await
navigation while clicking the exact encoded `newlang` link. Comparable localized
tests restore English within their owning case.

The cleanup does not swallow or retry failures. Failed restoration or logout
still fails the test. The shared authentication helper remains unchanged and
strictly expects the English login/logout baseline, so future locale leaks remain
visible. Fixing the owning mutator is preferable to weakening the shared helper;
the small local helper matches neighboring conventions and needs no generalized
abstraction.

Attempt 1 evidence is consistent with the defect: the localized case persisted
Czech for `test-admin`, its English-only logout failed, and three later scripts
saw the same state. All five compressed-send storage scenarios passed. The
unchanged attempt 2 executed no tests because it was canceled while queued.

Quick checks at `12f02d1f` passed: locked-flake Node syntax, `webui.nix` parse,
CI-selector regression (16 runs, 55 assertions, no failures), exact four-script
discovery without VM execution, `git show --check`, and all mandatory hooks
without bypass.

## History and remaining gate

The complete series is coherent:

1. `5629c06e68a1e03b564fb6a485ef20e55c3dd4f3` — compressed-send policy.
2. `cc494afeca6757a7cafb7476271e0342e7347b1b` — transfer-integrity tests.
3. `12f02d1f0b9d941212b8282ad10684cb842fbcc0` — independent WebUI fixture isolation.

Unpublished amend predecessors are not ancestors and no obsolete repair history
remains. There are no migrations, schema changes, dependency or lock updates,
generated-artifact streams, or repeated update streams. No product documentation
change is useful for this test-only correction; diagnosis and verification
provenance belong in session evidence.

The remaining risk is runtime-only: verify that restoring English works in the
real WebUI VM and that the three downstream scripts retain their strict English
baseline. The accepted long check is:

```sh
./test-runner.sh test --stop-on-failure \
  --state-dir /tmp/vpa-webui-locale-12f02d1 \
  'webui#{storage-backup-export,networking-dns,vps-lifecycle,incident-escalation}'
```

Preserve the original and follow-up review reports for unchanged compressed-send
content.
