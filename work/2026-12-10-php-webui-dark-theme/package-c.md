# Package C: PHP caller colors

Owner: `implementer2`. Design: [design.md](design.md), package C. Status:
final package acceptance complete by the lead from exact commit/owned-byte
equality, normal hooks, 23 tests/414 assertions and targeted source inspection.
C's commit window is released; product source remains frozen for D. C retains
narrow review-fix ownership. Complete-branch review remains with the lead.
No integration, deployment or lifecycle work is included.

## Scope and revisions

Repository/worktree:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-10-php-webui-dark-theme/vpsadmin`.
Branch: `2026-12-10-php-webui-dark-theme`. Initial base and C's tested
pre-commit head: `433654d5a0bebb0a34fad695307415a54c19828d`. A has since
committed `830d96a87b058fb794b39e1555bbe668081514f1`, followed by B at
`3019cc2c140ecc1d23c8caba537779c6a45d4c39`. C's exact final commit is
`3753a5ab0155fa8f00dfbeb54a4211b13657e88e`, with parent
`3019cc2c140ecc1d23c8caba537779c6a45d4c39`. Its source bytes match the
accepted quick-check inputs exactly. No owned unstaged changes remain and
the shared index is empty after C's reconciliation.

Exact changed paths:

- `webui/lib/functions.lib.php`
- `webui/forms/cluster.forms.php`
- `webui/forms/dataset.forms.php`
- `webui/forms/dns.forms.php`
- `webui/forms/networking.forms.php`
- `webui/forms/node.forms.php`
- `webui/forms/oom_reports.forms.php`
- `webui/forms/security_advisory.forms.php`
- `webui/forms/users.forms.php`
- `webui/forms/vps.forms.php`
- `webui/pages/page_adminm.php`
- `webui/pages/page_index.php`
- `webui/pages/page_networking.php`
- `webui/tests/Regression/NetworkAvailabilityTest.php`
- `webui/tests/Regression/NodeEvidencePagesTest.php`

Diff: 83 changed lines in each direction across these 15 files. There are 124
production `var(--vpsadmin-*, ORIGINAL_LIGHT)` wrappers and two expectation
wrappers. All original literal spelling/case is retained. The wrapper-removal
audit reproduces all 15 original base files byte-for-byte, preserving function
signatures, conditions, labels, escaping, layout declarations, helper calls,
sorting, validation, authorization and action behavior. The table helpers and
external chart/iframe contents are unchanged.

## Token and residual inventory

| Token suffix | Production uses | Original fallbacks |
| --- | ---: | --- |
| `table-heading-bg` | 42 | `#5EAFFF` |
| `table-heading-text` | 43 | `#FFF`, `#ffffff` |
| `surface` | 3 | `#FFF`, `#fff` |
| `muted` | 3 | `#A6A6A6` |
| `success-text` | 2 | `#20c220` |
| `success-bg` | 5 | `#DFF0D8`, `#66FF66` |
| `warning-bg` | 8 | `#FFE27A`, `#FFA500` |
| `danger-bg` | 7 | `#F2DEDE`, `#FFCCCC`, `#B22222` |
| `disabled-bg` | 3 | `#A6A6A6` |
| `activity-1-bg` | 1 | `#BBFFBB` |
| `activity-2-bg` | 2 | `#99FF66`, `#66FF66` |
| `activity-3-bg` | 2 | `#66FF33` |
| `activity-4-bg` | 3 | `#33CC00`, `#22FF22` |

The clarification round initiated with message
`e7e1fb4e-c35b-469e-8dfa-cf1c50aff56a` ended with architect0 confirming
the recency, session and privilege mappings. Payment `#66FF66`
uses `success-bg`; privilege `#66FF66` uses `activity-2-bg`. CSS owner
`implementer1` received the final token inventory and unpaid-link contrast
reminder in message `83b8010d-5139-4d07-9949-9201cc12bc08`.

After stripping wrappers, the only hex match in the production caller inventory
is `webui/forms/users.forms.php:1485`, the second `'#fff'` argument to
`table_tr`. It is a class argument, not a color; preserving it avoids an
unrelated helper/hover behavior change. The first argument is themed with
`surface`. Architect explicitly confirmed this exclusion.

A broader `rg` scan of first-party `webui/{lib,forms,pages}` found no additional
rendered color owner. `page_adminm.php:18` keeps `background:transparent` for
the existing icon button. The table helper's background-string assembly stays
unchanged. Hex matches in updated code are original light fallbacks. Other
tests' matches are HTML entities or VPS IDs, not color expectations. Vendor,
unused sample HTML, AppleDouble files, legacy IE CSS, Munin images and remote
documents retain the design's exclusions.

## Checks and commands

- Scoped `git diff --check -- <15 paths>`: passed.
- Source audit: remove only
  `var\(--vpsadmin-([a-z0-9-]+), (#[0-9A-Fa-f]{3,8})\)` wrappers, compare
  each result with `git show 433654d5a0bebb0a34fad695307415a54c19828d:<path>`:
  passed byte-for-byte for all 15 paths.
- Residual scan:
  `rg -n '(#[0-9A-Fa-f]{3,8}\b|\b(color|background|bgcolor)\s*[:=])' webui/lib webui/forms webui/pages --glob '*.php' --glob '!._*'`:
  completed; exclusions above.
- `rg` over `webui/tests` confirmed that the two assigned regression tests are
  the only color-string expectations affected by this package.
- `nix develop .#webui --command bash -c '<php --version; php -l each of the 15 owned files>'`:
  passed all 15 files, PHP 8.4.28, exit 0, 8.69 seconds including shell setup.
  The declared component shell changes directory to `webui`, so paths passed
  to `php -l` omit the `webui/` prefix.
- `nix develop .#vpsadmin --command php-cs-fixer fix --dry-run --diff --using-cache=no --config=.php-cs-fixer.dist.php <15 owned paths>`:
  passed, exit 0, no files require formatting; fixer 3.95.1 on PHP 8.3.37,
  analysis 5.884 seconds. Tool session `83859` completed and is quiescent.
  This preflight does not replace the required commit hooks.
- First focused PHPUnit requested through lead-owned monitor:
  `nix develop .#webui --command vendor/bin/phpunit --filter 'NetworkAvailabilityTest|NodeEvidencePagesTest'`.
  Monitor `2673554166604b53aef4a9077e6bd4e7` passed exit 0:
  23 tests, 414 assertions, 1 deprecation. PHPUnit's own time is 3.956 seconds
  and memory is 26 MB. The monitor reported 6.2 seconds; the completed raw
  command event records 11.405911373 seconds including shell setup. Lead
  confirmed no active sessions. Exact existing output at tool session `73279`,
  chunk `bffee0`, contains progress `D` markers and the deprecation count but
  no message/file/stack, so its origin is unknown. No pre-existing or
  package-related origin is claimed and no rerun is planned. The requested
  separate log file was not confirmed; raw utility transcript evidence remains
  at `/home/aither/.local/state/dev-workspaces/codex-homes/vpsfree-cz/sessions/2026/12/10/rollout-2026-12-10T18-48-48-01a26112-713f-7ba3-aea3-64d3b60b5c7d.jsonl`.
  No full PHPUnit run was needed by the lead's proportional verification decision.
  No long integration or browser run was started.

## Commit and peer reconciliation

The lead granted C's exclusive index/staging/commit window after A/B completed.
Before staging, C verified exact parent
`3019cc2c140ecc1d23c8caba537779c6a45d4c39`, an empty shared index and an
active executable Overcommit pre-commit hook. A snapshot of every nonignored
peer source path captured the complete pathset, file modes, byte counts and
SHA256s (symlinks retain their targets). The snapshot also captured all 15
owned files. Only the exact 15 paths above were staged; the staged pathset
and `git diff --cached --check` passed.

```sh
nix develop .#vpsadmin --command git commit -F /tmp/php-webui-theme-package-c.commitmsg
```

Commit `3753a5ab0155fa8f00dfbeb54a4211b13657e88e` has subject
`webui: theme inline PHP state and heading colors`, and changes exactly the
15 owned files (83 insertions, 83 deletions). The command completed exit 0 in
tool session `60728`, terminal chunk `96080d`. No command session remains.
Normal pre-commit hooks passed: Nixfmt, MigrationSpecs, PhpCsFixer,
VpsadminWebuiI18n and VpsadminApiI18n. Normal commit-message hooks passed:
SingleLineSubject, TextWidth and TrailingPeriod. No manual stash, reset,
clean, bypass, push or rebase was used.

Post-hook reconciliation verified:

- All 3,327 nonignored peer paths retain exactly the same pathset, modes,
  bytes and content hashes/targets.
- All 15 owned files retain their pre-hook bytes and are the exact committed
  pathset; therefore the accepted source/quick-check evidence is unchanged.
- The commit parent is the expected B head, the shared index is empty, and
  no owned unstaged changes remain.

Disposable local evidence:
`/tmp/php-webui-theme-package-c-snapshot.json` and
`/tmp/php-webui-theme-package-c-reconciliation.json`. C released the window
through report `5537e190-496a-4cfd-a979-dd031e38f71a` and keeps product writes
frozen for D. No checks were rerun after the byte-preserving commit.

## Dependency setup reconciliation

The lead granted one exclusive `webui/vendor` setup window; it is released.
One registered command ran:

```sh
nix develop .#webui --command composer install --no-interaction --prefer-dist
```

Monitor `2673554166604b53aef4a9077e6bd4d5` reported exit 1 after 6.1 seconds
because its `tee` destination's parent directory was missing. The source
command completed installation/autoload once. Lead supplied tool session
`34226`, chunk `45ae18`, and confirmed no still-running work. Installation was
not repeated for a log.

Reconciliation verified unchanged input SHA256s and an empty Git diff for all
three files:

| Input | SHA256 |
| --- | --- |
| `flake.lock` | `c869d13d58e7919955f885916facd409ac26f541c56e05e38942564090a614be` |
| `webui/composer.json` | `2bd47c0cfb9e2a33627bafcaf3bf8d5bfdad678775d77859b8589d0e943e6b84` |
| `webui/composer.lock` | `e7bedd17d043198278c6bc97d30316d4d3262110d214e41b718f2b5162f23f29` |

All 45 installed runtime/dev package entries match the lockfile's complete
version/source/dist identities. `haveapi/client` is 0.32.0, PHPUnit is 13.5.2;
`vendor/autoload.php` and `vendor/bin/phpunit` exist. The existing shell hook
at `flake.nix:557-558` invokes `composer global require
svanderburg/composer2nix` in `/home/aither/.config/composer`; its output accounts
for the reported `composer.json`/lock writes without project source changes.
The subsequent syntax command visibly confirmed this global working directory.

`webui/vendor` is Git-ignored and retained for A/C quick checks. It is not a
Nix store output and requires no new GC root. No standalone Nix output, VM,
service or background task was created by this package. The syntax batch and
formatter preflight are complete; no package-owned command session is running.
Implementer0 received vendor readiness and window release in message
`17709bcc-dd4b-46c3-8247-e0b059a4ef4a`.

The focused C run left untracked `webui/.phpunit.cache/test-run-history`.
After D committed `c7d3fc79f56323a1e644fafcf9846efe6151655b` and released
its window, the lead released exact artifact cleanup. C verified current-user
ownership, a regular/untracked file and exact equality with its original
pre-commit snapshot: mode 0644, 1,975 bytes, SHA256
`f053bbdad271f862ec666c04ba5ae6c7360b69a3ba5a2477ca19bb041028ec98`.
No active PHP test or Composer-test process was present. C removed only this
file, then removed its directory with `rmdir` because it was empty. No recursive
cleanup, source/`.gitignore` edit, test run or Git mutation occurred.
`git --no-optional-locks status --short --branch` showed a clean source tree
at the D head, and the cached diff was empty. Cleanup window release was
reported as `2a3cbe04-9fb5-47dd-a3e9-2cfb695d8ba1`. Disposable verification
receipt: `/tmp/php-webui-theme-package-c-cache-cleanup-before.json`.

## History, compatibility and documentation

No migrations, persisted server state, API/generated clients, daemon protocol,
Nix options, dependency versions or external consumers change. There is no
transitional migration or obsolete implementation in this package. C consists
of one logical final commit without superseded/fix commits or dependency-update
streams. Whole-branch history and independent final review remain part of the
lead-owned review packet; this receipt establishes C's provenance only.

The existing design owns the token/fallback rationale; durable theme-maintenance
documentation remains with the owning CSS/JS package and lead decision. A
separate caller manual would duplicate that convention. KB impact assessment
belongs to implementer4; this package changes no labels, routes, semantic IDs,
markup structure or screenshots. Actual dark appearance and contrast remain
dependent on B/D verification and independent final review.

Next dependency: D's remaining work and complete-branch independent review.
Final C package acceptance is complete. Source writes remain frozen for
Overcommit's temporary stash/restore handling of unstaged tracked peer files.
Exact PHPUnit cache cleanup is complete and its window released. No further C
check run is needed absent changed inputs, a concrete failure or review finding.
