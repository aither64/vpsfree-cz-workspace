# Host-helper and provider-worker preparation

Current followthrough: final-head CI `47235555066`, attempt 1, failed on source
`1b965cb19a8d50fdba8cd38425fde44daa6c275c`. A bounded fixture correction and its
focused batch passed locally. The correction is folded into the owning helper
commit and published at `c83641c160646886329bd6d6f75702e8da7c1535`; all windows
are released. The original CI failure is retained below. New verification,
consumer refresh and review reuse remain lead-owned.

Status: accepted source/quick scopes and writing passes committed and published
as two focused commits, final head `ffde2a47762e34472da808eb601ae679026a6ebc`.
Exclusive source/index/commit/publication window released. Composed independent
review and supported live cutover remain lead-owned. No live action taken.

## Source and boundaries

Initial source was A0 `31aa36867f629327fc0abf6d17cb87f9d78a8973`. D's separate
commit advanced the shared feature checkout to
`ef5b29f0c00b133220630c0de4cecbffa9425a90` during this package. The current patch
is based on ef5b; D's committed work is preserved. Branch remains
`2026-12-02-codex-provider-fallback-a0-preflight`.

Accepted briefs are `design.md:3025` and its provider-worker extension at line
3250. Owned files:

- `libexec/workspace-host`: 32 lines for reader compatibility/parser reuse,
  plus three lines for registered provider-worker `try-restart`.
- `test/workspace_host/agent_team_registration_test.rb`: reader drift,
  same-reader compatibility, malformed/unsupported/legacy handling and busy/idle
  ordinary cutover with exact marker preservation.
- `test/workspace_host/live_switch_test.rb`: directly implicated fixture addition
  (four changed lines), explicitly declaring the intended 3/3 reader contracts
  for existing same-reader transition tests.
- `test/workspace_host/profile_transition_test.rb`: registered/state-absent unit
  selection, deferred portals, service-error forward recovery, actual generation
  lock join and blocked new effects, retained request data.
- `docs/team-reporting-upgrade.md`: compatibility/recovery explanation; the lead
  accepted its main writing pass unchanged.
- `docs/codex-providers.md`: only the new Progress/recovery activation paragraph.
  D's file was committed and clean at ef5b before this edit; its introduction and
  worker-settings content is untouched. The lead accepted the additional main
  writing pass unchanged before commit.

Current delta: six files, 326 insertions and 18 deletions, mostly tests. No
server.go, communication codec, frontend, runtime-contract value, reporting
policy, native RPC, CW, service template, saved identity or provider request
format change. No new framework or generation registry.

## Contracts

Only a package-path difference with matching supported declared Codex binding and
runtime-authority readers can use reporting invocation normalization. Retained
3/3 versus selected 4/4 requires ordinary replacement even under policy 4.
Generic runtime authority schema 2 is irrelevant. Bounded strict JSON decoding
rejects duplicate keys, nonobjects, oversized and malformed declarations.
Missing declarations do not establish path compatibility; exact legacy launch
and policy/tool/authority checks remain. The actual launch marker is preserved
until the ordinary replacement writes and verifies its exact selected launch.

After unit reload, existing configuration try-restarts only exact registered
provider units with state. It never enables or starts an inactive provider unit.
Existing transition EX joins an admitted generation SH before replacement; a
new worker cannot enter its guarded effect while that EX remains held. Deferred
portal handling, snapshot/package admission and unknown-native-effect fences are
unchanged. Service errors propagate through existing forward recovery.

## Quick evidence and limits

Repository Nix environment, aggregate Ruby entry, disposable fixtures only:

```sh
nix develop --command ruby -Itest test/workspace_host_test.rb \
  --name '/test_(monitor_startup_|communication_tool_change_|reporting_|legacy_reporting_|reader_contract_|inventory_|reconciliation_uses_launch_|pending_evidence_|registration_marker_|provider_service_|deferred_service_|deferred_portal_)/'
```

Session 41277: 24 runs, 274 assertions, 0 failures and one fixture error,
3.537654 seconds. The 23 passing cases cover the reader cutover and service
selection/locking/deferred paths. The original command remains recorded exit 1.

The remaining public activation-failure fixture initially lacked the ordinary
private directory/UUID shape, then exposed its missing catalog and incomplete
hand-written legacy operation fields. It now uses the existing fake catalog
seam and the real legacy request producer once, with one disposable original
UUID. This keeps actual package admission and startup argument checks. All
service/native transport remains the existing fake-service fixture.

After correcting that one fixture, the exact focused command passed:

```sh
nix develop --command ruby -Itest test/workspace_host_test.rb \
  --name test_provider_service_restart_error_retains_selected_forward_generation
```

Session 57755: exit 0, one run, eight assertions, no failures/errors/skips,
0.168400 seconds. It proves the exact provider `try-restart` error leaves the
selected forward generation and pending target intact, preserving original
request/receipt bytes. Unchanged passing scopes were not rerun for confidence.

Other completed attempts: 78387 exposed the isolated file's existing cross-file
fixture dependency; 62214 exposed five reporting fixtures without reader
declarations. Both were corrected through the aggregate loader and explicit
fixture contracts. Worker fixture attempts 8131, 13221, 70683 and 83098 retained
their real failures; 13221 also passed the other two provider-service cases
after their UUID fixture updates. All these tool sessions are joined. Ruby
durations above exclude unmeasured Nix waiting; they are not total working time.
`git diff --check` passes and the index is empty.

No live unit, native process, reload, profile selection, reconcile command,
provider request, claim, lifecycle action, CPU capture, build, VM or CI run was
performed. These tests establish disposable source behavior, not actual helper
or selected-worker liveness. Root owns later reviewed idle-window disposition
and exact helper/monitor/provider-worker acceptance.

## Delivery receipt and history

Two independently reviewable commits, each with its exact staged patch, parent,
tree and file inventory verified after commit:

| Commit | Tree | Files |
| --- | --- | --- |
| `f6fdd0ae37853ea0e6db5d78b2fa56b9d6d1b9ce` — helper reader compatibility | `a894cceacc83309c2bbc638f182083ebd13777a1` | Host reader hunks, registration/live-switch tests, reporting upgrade guide |
| `ffde2a47762e34472da808eb601ae679026a6ebc` — provider-worker activation | `c0e83c06a1c5a9ea898e504b1ee9bfb0aecea0ba` | Three-line host configuration hunk, profile tests, provider paragraph |

The first parent is ef5b; the second parent is f6fdd0a. Interactive hunk staging
excluded the worker change from the helper commit. The resulting helper host
blob is `b8483612fc7b67d21cfbd287ee7508b155bef324`, matching the pre-extension
source. Final host blob is `45df10d40232972ae3b75be8c7e22d3d2d318e1e`.
Final blobs for registration/live-switch/profile tests are respectively
`6e03c6e095ab28632983e52f4954de3d7cc610a0`,
`b68da82fafdae90be6b7b7b7c7853656f165ffd5` and
`d0ce44fcfe3ebd6b30828e4d8d0808d175d1ecc1`.
The reporting/provider documentation blobs are
`4a08dd23e3d1ee0a7fbd50a2e5455f2ceadc74d7` and
`c86f18d7f416998e1f6f02e447b732373f49e651`.

Binary patch SHA-256 proofs:

- Helper staged/committed patch:
  `d991c91cd3db614784585dc6b4fd34d071bd039a8c3b13e5bce5e73d576c4813`.
- Worker staged/committed patch:
  `b6188ef6caa8802ac15267ffc284851d12a5f74eb1d0d48544a95a46d81c6cb9`.
- Full ef5b-to-final patch, identical to the pre-stage owned six-file patch:
  `76018f243fcaef9e5c09f996a8c38fe34eca3d8b244ea5ff5dcad8e8b678d03a`.

Both commits used ordinary `nix develop --command git commit -F` with private
temporary message files. No declared hook framework or active hook was found;
hooks stayed enabled and no bypass occurred. Nix shell setup is distinct from an
application build or check. Source/commit sessions 48445 and 35413 completed.

Published only canonical `refs/heads/2026-12-02-codex-provider-fallback` over SSH,
with ancestry proved and exact expected-old ef5b lease. Fresh remote readback
returned the full ffde2 head; local canonical CAS ef5b-to-ffde2 succeeded and
origin tracking matches. Publication/readback sessions 53334 and 89340 joined.
The c94 recovery ref remains retained; no default write, pin update, duplicate
remote branch, source rewrite or foreign checkout mutation occurred. At release,
the index was empty and all six owned paths were clean. B's dirty
`portal/internal/communication/{service,store}.go` and
`portal/internal/web/communication.go` were preserved unstaged.

The complete current canonical series from public base
`68a6b94a20a4f35639b66b49f11ae20ebc959a06` is:

```text
dd9cccfae18912a17f94fdbf390409c2e8953651
c6447ec21a0f30e642e67db4d0b91ca2e724c18c
8c8112cd3625ed09159250b15a65629d60030027
10714100a4ac9bc9bf8c79ca7b0b31f33e4a4143
00f64bce72e0ab751f1676ced4da9d5f391187a2
1bb5e21aa9f9cd121858d7fd2acf732ca998b987
5b2a97970ca01b28e72034b2e4f355973df947d7
ed817bcb5d933c32821f573d0de5dfcc445f1b48
c94fc0d88154f8b7c2077f679e5e49ed63f97650
31aa36867f629327fc0abf6d17cb87f9d78a8973
ef5b29f0c00b133220630c0de4cecbffa9425a90
f6fdd0ae37853ea0e6db5d78b2fa56b9d6d1b9ce
ffde2a47762e34472da808eb601ae679026a6ebc
```

Only the last two commits belong to this package. There are no superseded or
follow-up commits to consolidate in its ef5b-to-final range, and no new migration,
persisted format, dependency stream or contract-value change. Existing parent
history and compatibility provenance retain their owners' accepted evidence.
Root owns composed whole-history review, not this package's publication alone.

Committed anchors: `libexec/workspace-host:1598` configuration and line 1619
provider try-restart; line 2012 bounded startup reader, 2025 reader contract,
2268 equivalence. Registration tests begin at lines 171, 198, 234 and 251;
live-switch fixture at line 135; profile service tests at lines 1393, 1428 and
1466. Documentation homes are `docs/team-reporting-upgrade.md:14` for helper
compatibility/recovery and `docs/codex-providers.md:91` for provider activation.
Both main-context writing passes were accepted unchanged.

The live native process remains untouched. Implementation/publication is
complete; host review fixes and live-support responsibility remain with A0.

Release report `562eefeb-3ec9-4cec-996f-8aa0f2ed7570` was twice definitively
refused by the CLI as busy, and the public report tool rejected the retained
caller. Final receipt report `b149c35a-902b-40ae-9704-06a61ce5f87e` was also
refused busy, with no delivery. No report attempt repeated a source command or
publication. The window is released and no A0 source/index handle remains held.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/>.

## Final-head CI fixture followthrough

The saved `final-consumers-1b965/ci-terminal-failure-receipt.json` has SHA-256
`ce08addc820a58b2d1631ce903724b9a61d3b266edd7de6973017095bede27ef`.
Its existing ZIP and named log member were read locally and their full hashes
matched the receipt. No new download or CI request was made. CI run
`47235555066`, attempt 1, workflow `354263807`, at exact head
`1b965cb19a8d50fdba8cd38425fde44daa6c275c` remains terminal failure: 386 Ruby
tests, 6277 assertions, one failure, zero errors and five skips, 61.114608 seconds.
The log member's lines 7152–7155 identify
`test_monitor_helper_epoch_routes_frozen_reporting_four_source_through_maintenance`
at `maintenance_test.rb:259`, assertion “same native and reporting-4 invocation”.

Cause is confined to this test's setup. The shared reporting fixture declares
3/3 readers in both packages (`live_switch_test.rb:140`). This maintenance test
then replaced only its source package contract with the current 4/4 contract
(`maintenance_test.rb:248`) while retaining the second package's 3/3 readers.
The required production equivalence check correctly rejects that pair. The
test's intended initial same-reader/live-policy-2 comparison therefore did not
match its assertion. Its later policy-3 maintenance-boundary checks remain valid.

Only `test/workspace_host/maintenance_test.rb` changed: four insertions and one
deletion. Its initial source-contract setup now applies to both disposable
packages. All original assertions, frozen `LiveSwitchPolicyTwo`, production
behavior, strict missing/malformed handling and the shared fixture remain
unchanged. Tested file blob: `d620c77b2f235ca9ae847eb8d01caeda7123670a`.
Base is the clean frozen 1b965 checkout on
`2026-12-02-codex-provider-fallback-cpu-ids`. No other source edit was made.

One meaningful affected batch used the existing aggregate loader:

```sh
nix develop --command ruby -Itest test/workspace_host_test.rb \
  --name '/test_(monitor_helper_epoch_routes_frozen_reporting_four_source_through_maintenance|observer_policy_cutover_uses_frozen_source_maintenance_predicate|reporting_reader_bridge_|reporting_package_path_compatibility_|legacy_reporting_policies_|reader_contract_cutover_)/'
```

Result: exit 0, eight tests, 147 assertions, zero failures/errors/skips,
2.121696 seconds of Ruby execution. Tool session 27410 is joined. Nix shell
setup/waiting was not separately timed. The affected batch includes the exact
failed case, related frozen-source/epoch behavior and positive/negative reader
compatibility. `git diff --check` passes. No whole Ruby, Go, native or browser
suite was rerun; this focused result does not replace the original CI result.

At the readiness boundary the index was empty; only the assigned maintenance
test was dirty. The lead accepted the narrow correction and released an exclusive
own-branch/index/commit/rebase/publication window. The following publication
completed within that authorization. No live or native action was taken.

### Fixture correction history and publication

Created `2026-12-02-codex-provider-fallback-helper-fixture` at old head 1b965,
preserving the CPU branch at literal 1b965 and A0 branch at literal ffde2. Staged
only the accepted maintenance test blob and proved its staged binary patch
matched the working patch exactly. Before history changes, the staged expected
tree was `4862738f28df2923174eff965ba9c790807d9eda` and the fixture patch SHA-256
was `cdcd86b1b203cb6b4c0f9e8c87948011b8919a7375d36621c3d6279068208f80`.

Ordinary Nix `git commit -F` made a temporary fixup, then controlled interactive
autosquash from literal ef5b folded it into the owning helper commit. Both
`--no-autostash` and `--no-update-refs` were explicit. Existing hooks remained
enabled, with no bypass. There was no conflict, source edit or message change
during the rebase. Successor mapping:

| Original | Successor | Meaning |
| --- | --- | --- |
| `f6fdd0ae37853ea0e6db5d78b2fa56b9d6d1b9ce` | `52e3d01f2acd78b027d7369054376b950f6bfd11` | Helper compatibility, now including only the fixture correction |
| `ffde2a47762e34472da808eb601ae679026a6ebc` | `cbe099d1f27bdb7fd13428406cdf2378c86afe15` | Identical provider-worker patch and message |
| `1b965cb19a8d50fdba8cd38425fde44daa6c275c` | `c83641c160646886329bd6d6f75702e8da7c1535` | Identical B communication patch and message; final head |

The final tree exactly equals the expected pre-rebase tree above. Its diff from
old 1b965 contains only `maintenance_test.rb`, with the exact accepted blob and
patch hash. The series remains fourteen logical commits from public base 68a6;
its first eleven commits through ef5b retain their literal IDs and order, including
the deployed c94 ancestor. All fourteen full commit messages are byte-identical;
the other thirteen ordered binary patches are byte-identical. No migration,
format, pin, production or documentation change was added by this correction.
The complete old/new comparison is
[helper-fixture-range-diff.txt](helper-fixture-range-diff.txt), SHA-256
`6d8ba93a6ddf0a7a64088873d582a67d08678a1004a6fbfec3c39d8926f8dbb0`.
[helper-fixture-history-proof.json](helper-fixture-history-proof.json) records
the full fourteen-entry mapping, tree/patch/check bindings and limitations.

Canonical SSH publication used exact expected-old 1b965 lease after proving the
same literal ef5b prefix and c94 ancestry. Fresh remote readback returned c836;
remote default remained literal 68a6 and recovery remained literal c94. Local
canonical CAS 1b965-to-c836 succeeded; origin tracking matches. All other 1120
preexisting local/remote-tracking refs matched their full sorted inventory hash,
`1fe681e0079a8a5335db320d190c50a0fb3b72efbba0ee882861f481a3edd0be`.
Local default stayed `52dcd471186ef874c5c93f4133744195d4815454`. Old supported
and recovery refs were not rewritten; no additional remote branch was published.

Commit/rebase/proof/publication handles 64315, 31088, 65962, 65061 and 65826 are
joined. At release the entire worktree and index were clean; no pending source
or remote mutation remains. The focused result was not rerun after reconstruction.
No new CI query, build, browser/native run or live action was made. Root owns its
independent expected-tree reconstruction, focused acceptance/review reuse and
the next coherent consumer/verification window.

Early release report `2378a2c2-df00-494f-8bf6-49e1a4490b6d` was refused by the
public report tool as inactive caller and twice by the CLI as busy, with no
delivery. No report retry repeated a source or publication action.
