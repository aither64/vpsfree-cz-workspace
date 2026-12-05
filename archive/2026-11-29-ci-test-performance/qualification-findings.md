# More precise CI qualification

Owner: implementer1. Investigation only, 2026-11-29. The previous selection
package was accepted; this is the subsequent qualification package. No code
edits, builds, Nix evaluations, integration runs, CI mutations, or commits.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-ci-test-performance/>

## Actionable first change

Separate **test-owned changes** from changes to the application they test.
An edit to one browser spec, its private helper, or one integration scenario
does not require all runtime scenarios in its subject domain. The existing
selector and existing test-name/script tags can express the first improvements;
no new selector engine, suite, parallel runner or mock backend is needed.

The bounded pilot below changes three mapping groups only. It preserves broad
runtime/shared-input selection, unknown-path full fallback, multi-file tag union,
and the full-suite schedule/manual mode. Its goal is fewer scripts and parent
tests per ordinary push, not merely earlier dispatch of the same heavy work.
There is no measured speedup or feedback-time budget in this report.

## Source identity, procedure and evidence

Fresh `dev-session current` and both `DEV_SESSION_*` values matched
`2026-11-29-ci-test-performance` in the bound workspace. Live same-session roster
confirmed assigned peers and write access. Required workspace procedures,
documentation skill, vpsAdmin AGENTS/testing/development guidance remain applicable
from the preceding package; source head is unchanged. Lead owns plan/state and
tracking commits; architect0 owns design/synthesis.

Fresh `gh api repos/vpsfreecz/vpsadmin/commits/master --jq '.sha'` returned
`8df386afd5c32d8c03589fa4bd60f77509780a90`. All vpsAdmin source references below
use this exact head. Pinned runner references use vpsAdminOS
`e9d55bada43c888ae91139d549d156a0831817de`, unchanged from
[selection-findings.md](selection-findings.md).

Inputs were immutable source blobs from the canonical bare clone, same-session
peer reports and an isolated temporary Ruby selector diagnosis. No peer
worktree/session sources were retained. Commands included:

```sh
git --git-dir=repos/vpsadmin.git show 8df386afd5c32d8c03589fa4bd60f77509780a90:tests/ci-selection.yml
git --git-dir=repos/vpsadmin.git show 8df386afd5c32d8c03589fa4bd60f77509780a90:tests/ci-tags.nix
git --git-dir=repos/vpsadmin.git grep -n security-advisory.cjs 8df386afd5c32d8c03589fa4bd60f77509780a90 -- tests/playwright/webui
git --git-dir=repos/vpsadmin.git show 8df386afd5c32d8c03589fa4bd60f77509780a90:tests/suite/webui.nix
```

Bounded Python reads extracted `require('../lib/...')` statements from the 20
WebUI specs and the 19 Nix script-to-spec calls. The temporary Ruby diagnosis
loaded the committed selector plus committed YAML, then a candidate YAML in
`/tmp`; it compared 12 path lists. Temporary files were removed on exit. This
proves selector-output differences, not runtime success or evaluated inventory.

## Pilot: exact before/after mappings

All filters retain the outer `tag=ci && (...)`. The table shows tag unions
inside that expression. Browser/script counts here are **source-predicted**,
not a fresh `test-runner ls` result. Existing observed inventories are in
[run-findings.md](run-findings.md); no total before-count is invented where the
broader domains have other consumers.

| Changed input only | Current tags / unnecessary work | Candidate pilot tags / retained assertions |
| --- | --- | --- |
| `tests/playwright/webui/specs/auth.spec.cjs` | `auth,webui-auth`; backend auth-tagged scenarios are dragged in by a test-file edit | `webui-auth`; one existing `webui#auth` script runs the full changed spec against the real stack |
| `tests/playwright/webui/lib/pages/security-advisory.cjs` | `alerts,support,webui,webui-security-advisories`; `webui` forces all 19 browser scripts, plus non-browser alert domains | `webui-security-advisories`; its one actual spec consumer, preserving the existing whole serial workflow |
| `tests/suite/dns/server-zone-lifecycle.nix` | `dns,network,webui-networking-dns`; unrelated network scenarios and a browser script | `dns-server-zone-lifecycle`; one existing real DNS-node scenario, including create/update/destroy and runtime answer assertions |

Source proof and the required removals:

1. `tests/ci-selection.yml:97–102` mixes `auth.spec.cjs` with PHP login/security
   files and selects both frontend and backend tags. Remove **only the spec
   path** from that shared rule and add its own `webui-auth` rule. PHP/auth
   implementation changes continue through the original broad runtime rule.
   `ci-tags.nix:28–31,240–245` provides the script tag already.
2. The generic helper rule `ci-selection.yml:76–95` includes `lib/**`, while
   `199–208` also puts the advisory helper in the runtime alert/support rule.
   Adding another specific rule alone changes nothing because tags union.
   Replace `lib/**` with explicit currently known helper files, preserving
   `webui` for every existing helper except this private one; remove this helper
   from `199–208`; give it the dedicated script tag. `git grep` found its sole
   consumer at `security-advisories.spec.cjs:24`, with no other helper importing
   it. It imports shared `webui.cjs` itself (`security-advisory.cjs:3–7`); that
   dependency direction does not make sibling specs depend on the private helper.
3. Remove `tests/suite/dns/*.nix` from the domain rule at `357–365`, keeping its
   **runtime API/model paths** there. The three current scenario files can each
   map to their own existing name tag: `dns-server-zone-lifecycle`,
   `dns-secondary-transfer-errors`, `dns-zone-transfer-config`. Their `name`
   values are at each scenario's line 15; each has `ci` and a single
   `testScript`. `ci-tags.nix:120–124` exports every parent name as a tag.
   Shared `common.nix`, seed and machine/config changes keep their full rules.

This explicit-list pilot is conventional YAML maintenance. A new unknown helper
or scenario falls back to full, requiring a reviewed mapping. It does not need
priority rules, negative tag subtraction, dependency discovery at CI runtime,
or a global first-match selector change. A later cleanup can map other private
helpers/scenarios similarly after their consumers are checked.

Temporary diagnosis results also verified these safeguards:

- Advisory helper plus DNS scenario => union
  `dns-server-zone-lifecycle,webui-security-advisories`, rather than choosing
  just one changed component.
- `lib/pages/auth.cjs` remains `webui` before and after. **All 20 current specs
  import the auth helper**, so all 19 scripts are justified consumers.
- `webui/pages/page_login.php` remains `auth,webui-auth` in this pilot.
- Migration implementation, backup implementation, nodectld command, seed and
  package-lock examples below have unchanged selection in this pilot.
- An unknown `lib/pages/new-helper.cjs` => full, not skip or guessed narrow tag.
- Unknown runtime full fallback, CI tag constraint and existing zero-match
  fallback remain unchanged. Exact-once API full/core topic coverage is untouched.

## Browser granularity available today

`tests/suite/webui.nix:4959–5274` defines 19 independently selectable runner
scripts. Eighteen call one spec; `networking-dns` calls both `networking.spec.cjs`
and `dns.spec.cjs` (`5169`). The runner filters **scripts**, not individual
Playwright examples. `run_playwright` passes explicit file arguments, not
`--grep` or a per-change manifest (`549–579`). Thus a private-helper mapping
already removes 18 irrelevant browser scripts; it does not isolate an example
inside the one remaining spec. An eventual networking/DNS script split would
improve granularity but is not needed for this pilot.

Each script still uses `webuiTestScriptCommon`, and its before-suite calls
`prepare_webui_playwright` (`609–611`). That starts services and node1, waits
for nodectld/readiness, prepares pools/signing and the broad fixture set
(`497–508`, fixture generator `613` onward). Targeting `webui#auth` therefore
does **not** currently produce a cheap node-free auth test. Its assertions include
real OAuth redirects, password recovery, session/role menus and admin context
switches (`auth.spec.cjs:29–47,105–199,303–432`), while the PHP page performs
authorization/token/session actions (`page_login.php:25–94`).

The security-advisory spec deliberately has a serial admin workflow
(`security-advisories.spec.cjs:184–200`) that creates, edits, publishes, corrects
and retracts the same fixture. Do not use arbitrary example grep to shorten it
without preserving prerequisites. Playwright itself currently uses one worker
and `fullyParallel:false` (`playwright.config.cjs:39–46`).

The newer UI's browser mocks do not replace these PHP assertions. Implementer2
confirmed that its `page.route` mock intercepts browser requests, whereas PHP
calls HaveAPI from the server; newer React payload/rendering checks do not prove
legacy PHP sessions, CSRF/OAuth, API enforcement or real node effects. A real
API/database with fewer/no nodes may be a later topology package, as described
by that owner. This pilot retains existing topology and guarantees.

## Runtime qualification: representative next candidates and limits

The following before/after candidates distinguish **application-code changes**
from test-only changes. They are not all safe drop-in pilot edits. No complete
runtime dependency inventory or new Nix evaluation was done.

| Representative application change | Before | Candidate qualified ordinary-push lane / boundary |
| --- | --- | --- |
| `webui/pages/page_login.php` only | `auth,webui-auth` | Possible later `webui-auth` only, retaining real PHP/OAuth/session/role/context tests. Unlike an auth-helper edit, the PHP login page is already directly exercised in this spec. Keep API authentication changes broad; login/security shared library changes require broader consumer review. Pilot deliberately leaves PHP mapping unchanged. |
| `api/models/transaction_chains/vps/migrate/os_to_os.rb` | `storage,storage-migrate,vps,vps-migrate` plus lifecycle/user-core/admin-core browser tags | Full migration scenario family plus explicit swap and evacuation callers; add `webui-vps-admin-ops` for its actual migration wizard when frontend/end-to-end behavior needs qualification. Avoid unrelated storage-destroy/backup history and unrelated VPS clone/reinstall families only after caller inventory is accepted. A smaller one-data-check fast lane defers interrupted/descendant/evacuation guarantees and must say so. |
| `api/models/transaction_chains/dataset/backup.rb` | `storage,storage-backup,webui-storage-backup-export` | Keep broad runtime storage coverage in the initial pilot. A later policy could run local+remote full/incremental, one restore and rotation/shared-base probe by default; retain interruption/topology variants when their paths change and in full runs. `storage-backup` alone is unsafe because restore fixtures call the chain. |
| `libnodectld/.../commands/dns_server_zone/update_records.rb` | `dns,network,node,storage,supervisor,vps` | Candidate three existing real DNS-node scenarios, retaining record application/BIND reload/answer and transfer probes; browser `networking-dns` only when frontend/API-facing qualification also requires it. A leaf with explicit DNS handle can be separated from transport/framework files. This needs replacing/separating the `libnodectld/**` umbrella, not just adding a DNS rule. |
| Shared `libnodectld/.../commands/base.rb` or daemon/transport | Same six broad domains | Remain broad: command registration, parameter initialization, dispatch and result handling affect many commands. Do not apply leaf DNS qualification to shared framework changes. |
| `api/db/seeds/test.nix`, a packaged Gemfile lock, shared Nix config | Full `tag=ci` | Keep full in the pilot. These change common fixture/schema/dependency environments. Moving such full verification to a scheduled/integration lane is an explicit policy change with deferred coverage, not a selector correction. |

Concrete dependency checks preventing false negatives:

- VPS migration copies config/state/rootfs, moves network/resources/mounts and
  cleans source state (`migrate/os_to_os.rb:28–49,73–78,128–158,172–214`). Its
  direct runtime callers include scheduled migration
  (`api/lib/vpsadmin/api/tasks/vps_migration.rb:126`) and two swap phases
  (`transaction_chains/vps/swap.rb:133,293`). The evacuation tests invoke migration
  tasks and verify transferred data (`node-evacuate-basic.nix:47,110,146`,
  `node-evacuate-concurrency.nix:74,107–128`). A replacement of broad `vps` with
  just `vps-migrate` would miss these callers.
- `vps-migrate-with-data-check.nix:73–149` writes a sentinel/checksum, checks
  transfer handles, running state, retained IPs, destination contents and source
  removal. It is a meaningful real probe, not a substitute for all interrupted,
  descendant-mount and evacuation concurrency guarantees.
- The actual browser migration form is `vps-admin-ops.spec.cjs:119–149`.
  The explicit general VPS rule currently lists admin-core instead; its broad
  `vps` tag happens to include admin-ops through script tags. Removing `vps`
  without adding this direct consumer would lose the relevant wizard test.
- Backup delegates transfer plus source/destination rotation
  (`transaction_chains/dataset/backup.rb:7–31`).
  `storage/remote-common.nix:1615–1666` invokes the actual chain, and restore
  scenarios use this helper (`restore-after-reinstall-remote.nix:49,57,112`).
  Not every consumer has `backup` in its name. Remote full/incremental coverage
  verifies actual content, send/recv handles and shared-base preservation
  (`backup-full-incremental-remote.nix:18–22,57–70,120–175`).
- The nodectld leaf registers handle 5505 and `needs :dns`, applying original/new
  records for exec/rollback (`update_records.rb:2–23`). The real lifecycle test
  verifies that exact update handle, generated zone contents and a DNS answer
  (`server-zone-lifecycle.nix:140–173`). Its base class registers all command
  handles and initializes parameters (`commands/base.rb:3–24`), justifying a
  different, broader qualification boundary.

## Staged fast default versus residual full coverage

1. **First reduce proven irrelevant work:** apply the bounded test-owned pilot.
   Keep the changed scenario/spec and all actual helper consumers; avoid unrelated
   integration domains and browser scripts. Existing fast selector/component
   checks should remain, and application changes continue to use their existing
   runtime mapping. No extra heavyweight CI check is proposed.
2. **Then qualify application operations explicitly:** pilot one leaf operation
   at a time, using existing scenarios and assertion boundaries above. Keep a
   small meaningful real probe for changed node/data behavior; use cheap
   API/planning or pure/offline checks for logic they actually assert. A
   scheduled/full lane retains combinations and uncommon physical cases omitted
   from the ordinary-push lane. Record the deferred guarantees instead of
   claiming equivalence with the whole suite.
3. **Keep shared/unknown inputs conservative:** no guessed dependency graph or
   global reduction for shared seeds, package locks, transaction engine or
   command base. An accepted future full-suite policy can change their cadence,
   but this report does not silently weaken the present fallback contract.

Implementer0's [nonweb-cost-findings.md](nonweb-cost-findings.md) establishes why
this matters without WebUI: 119 non-browser parents accumulated 25.27 parallel
child-hours, with storage+VPS responsible for 71.4%; the observed non-browser
dispatch span was 7h20m34s. Those are neither CPU-hours nor sequential wall time.
Its offline topology replay versus live roundtrip example also shows that
qualification should preserve the right assertion, not rerun physical history
construction for every pure fixture/validator change. Different delete/rotation/
restore physical guarantees remain distinct even when setup is repeated.

Cancellation or latest-only queue policies still require cumulative coverage of
unvalidated changes; per-push `before..HEAD` is insufficient if an earlier run
was cancelled. Qualification does not resolve that independent constraint.

## Acceptance for an eventual implementation

Source-only acceptance for the first pilot should require exact selector results
for the three narrowed examples; unchanged results for PHP/runtime auth,
migration, backup, shared helpers/seeds/locks; correct union for a mixed helper
and DNS change; and full fallback for unknown paths. Verify the explicit helper
consumer list and each exact test-name tag against committed source. Ensure the
old broad patterns no longer match narrowed test-owned files. Existing selector
tests can cover these cases; no new testing framework is needed.

Before claiming actual selected counts in an implementation, compare existing
`test-runner ls --filter` inventories for the exact input revision in its normal
verification workflow. The present investigation intentionally did not run that
evaluation. Before shrinking runtime mappings, review the named physical and
frontend assertions and disclose what only the full lane still proves.

Package is ready for lead acceptance. No source implementation or timing claim
is delivered; runtime migration/backup qualification remains a separate deeper
policy/ownership package. Capacity is available after this report.
