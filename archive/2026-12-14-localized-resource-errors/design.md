# Localize cluster resource allocation failures

The [reported message](plan.md) is possible on vpsAdmin
`a2c7a56fdefe35cee716f757d49258659380b62d`. The API translates the error
prefix but receives an English reason from its own quota validator.
This is a source trace. The report alone does not identify the user's action.

## How the message reaches the user

1. `webui/public/index.php:72–79` uses the selected locale for both gettext
   and the HaveAPI client. `webui/lib/gettext_lang.lib.php` prefers the
   logged-in session language, then cookie, browser and English. Its switcher
   updates the API language and normally saves the preference. The PHP client
   sends `Accept-Language` (`getApiClientOptions`, HaveAPI 0.33.0
   `clients/php/src/Client/I18n.php`).
2. `api/lib/vpsadmin/api/i18n.rb` and HaveAPI 0.33.0
   `servers/ruby/lib/haveapi/server.rb:68–104` activate a supported request
   language, including regional matches. An explicitly unsupported header
   defaults to English. With no header the authenticated user's language
   applies, falling back to English. Keep this request scope intact.
3. VPS creation and cloning allocate CPU first
   (`api/models/transaction_chains/vps/{create.rb:18,clone/os_to_os.rb:113}`).
   Cloning an 8-CPU VPS with resources selected into an environment with no
   CPU left can produce this exact detail. At
   `api/models/cluster_resource_use.rb:48–75,118–140` a new allocation has
   no displayed VPS ID. With zero remaining, the current non-transfer
   display formula `(value_was || value) + remaining` gives 8 for a new
   request of 8. The request still fails. This figure can be misleading for
   a new allocation. Preserve the values and formula in this translation fix.
4. `api/lib/vpsadmin/api/cluster_resources.rb:230–270,349–450` raises
   `ClusterResourceAllocationError` on failed allocation, transfer or deferred
   update. `exceptions.rb:138–145` joins the record's `:value` strings with
   `; `. `api/lib/vpsadmin/api.rb:310–319` returns HTTP 400, false status and
   `errors.resource_allocation_error` with that reason unchanged. The existing
   smoke spec interpolates a supplied string and never exercises the validator.
5. `webui/pages/page_adminvps.php:188,362,1048` and
   `webui/pages/page_dataset.php:97,146` use the standard failure perex.
   `webui/lib/xtemplate.lib.php:625` calls `functions.lib.php:1692`, which
   adds gettext's `Error message` (`Chybová zpráva`) and the API message.
   The Czech API prefix `Chyba alokace zdroje` therefore sits between
   gettext's label and an English reason even with matching locales.

## Settled implementation package

Ready for lead allocation to **implementer0**. One owner for the vpsAdmin
feature worktree, index, temporary spec databases, changes, checks, commit
and follow-up fixes. No outstanding technical dependency. The lead owns the
final bilingual writing pass before commit. Consult architect0 for routine
clarification. The parallel KB assessment by implementer1 is read-only.

- Change `api/models/cluster_resource_use.rb` and
  `api/lib/vpsadmin/api/locales/{cs,en}.yml`. Translate at validation time
  using `VpsAdmin::API::I18n.t` like `api/models/incident_escalation.rb:48`.
  Use literal keys under `errors.resource_allocation`, separate from the
  existing wrapper. The catalog scans model calls with literal keys and
  checks the same named placeholders including repeats in both languages.
  Supply complete sentences for each reason and each advice variant.
- Cover insufficient allowance, per-object maximum and minimum, step size,
  exact lock, lower bound and upper bound. Only VPS and dataset shortages
  offer reconfiguration or support. Other owners get support advice alone.
  Keep the English meaning and existing identifiers. Use inclusive language
  for `not_less` and `not_more`, as equality is allowed. Preserve validation
  order, multiple reasons, admin override boundaries, reservations, transfer
  math, read locks, transaction rollback, exception types and `:value` errors.
- Keep environment labels such as `Production`, IDs, dataset paths, logins
  and custom resource labels as data. Use the existing localized
  `attributes.<name>.label` for standard English resource names that would
  leak into Czech (memory, disk space and IP labels). Limit this lookup to
  known defaults, including the IP labels in the original resource migrations
  and `api/spec/support/db_setup.rb`. Retain configured labels for custom or
  unknown resources and as fallback. Localize the owner nouns for VPS, dataset
  and user. Preserve the existing missing-row fallbacks to dataset ID or
  generic user, and the unknown class fallback. Keep size conversion and
  precision for memory, swap and disk space. Check zero in Czech since
  ActiveSupport defaults to English `Bytes` without a byte-unit translation.
  Use a neutral `0 B` there if needed, local to this formatter.
- No PHP, gettext, HaveAPI or global translation changes. Existing feedback,
  authorizations, forms and retries remain in place. The same validator
  supplies reasons for VPS updates, dataset quotas, IP usage and transfers.
  Other paths such as administrator package assignment
  (`UserResourceAllocationError`), VPS memory safety checks and the VPS count
  limit use separate action errors. They can still show English after a Czech
  WebUI label but do not feed this allocation wrapper. Maintenance reasons
  are administrator input. Keep these separate from this validator fix.

## Acceptance and evidence

1. Extend `api/spec/api/resources/vps_write_spec.rb` with a real rejected
   CPU allocation under `Accept-Language: cs` and `en`. Use the non-admin
   create fixture with a consumed budget and an 8-CPU request. Restore the
   real chain with `and_call_original` and `ensure_signer_unlocked!` as in
   the update examples. Reset headers. Assert HTTP 400, false status,
   localized wrapper, reason, advice, 0 remaining, 8 maximum, resource and
   environment, and no committed VPS or allocation. Assert independent
   expected text so an English fallback in Czech fails. Capture before/after
   evidence. An unsupported header should yield English.
2. Extend `api/spec/models/cluster_resources_spec.rb` with focused examples
   in both locales for the other branches above. Include combined failures,
   an existing object, size and numeric units, support-only IP/user wording,
   missing records and custom-label fallback. Reuse existing override and
   atomicity checks. The two existing specs belong to `vps` and `foundation`
   respectively in both plugin modes.
3. In the repository's `nix develop .#api` shell run
   `bundle exec rake vpsadmin:i18n:update`, inspect the normalized diff,
   then run `bundle exec rake vpsadmin:i18n:health`, focused
   `bundle exec rspec spec/models/cluster_resources_spec.rb spec/api/resources/vps_write_spec.rb spec/smoke/api_boot_spec.rb`
   and `bundle exec rubocop` on changed Ruby files. Use the isolated spec DB,
   required hooks and `git diff --check`. Return exact base and head, changed
   files, commands, results, remaining gaps, complete history and migration
   assessment. The lead coordinates independent review after commit and quick
   checks, before longer integration. Use the normal CI selector, including
   resource/environment, wire and locale consumers, and full/core API topics.
   Mock browser responses alone cannot verify the server's translation.

## Compatibility, documentation and recovery

Inspect the final complete diff per `docs/api-schema-export.md`. Record the
exact base, head, relevant files and conclusion in the task or review record.
Only runtime error strings and tests should change. The dynamic parameter
declarations in `ClusterResources.to_params`, plugin declarations, routes,
metadata, API version and response shape stay unchanged. On that evidence
stop before schema export or Go, Rust and TypeScript client generation.
Existing clients, CLI, Terraform and PHP keep their error handling. Consumers
matching English prose in Czech responses will see the corrected text.

Deploy API code and catalogs together through the ordinary release process.
Mixed API versions can return different prose. Roll back the API bundle to
restore the prior messages. No database, daemon, node, Nix or ordering change.
No deployment or integration is part of this package.

At `vpsfree-kb-contracts` revision `80dcb9796fe94d11136646cc951420aba860178b`,
the VPS management and environment scenarios capture forms and resource
views. The rejection detail is absent from the searched bilingual pages,
navigation, captures, fixtures and tests. The change introduces no new task
or control and changes no documented success path. Under the canonical
`docs/webui-change-workflow.md` relevance rules, leave the KB and pin alone
unless the separate assessment finds a consumer. The existing vpsAdmin
localization guide already describes the catalog workflow.

## Follow-up package for the VPS count limit

Include the per-environment VPS count rejection on member create and clone.
At the same base, `api/lib/vpsadmin/api/resources/vps.rb:384–385,1065–1067`
compares the member's active and suspended VPS count (`api/models/user.rb:344`)
with `max_vps_count`. Both branches send the same English literal to the
Czech perex at `page_adminvps.php:188,1048`. This is a quota rejection even
though it uses the ordinary action error. Exclude the running-VPS memory
guard at `vps.rb:588–593`, which protects current usage plus 128 MiB during
a reduction. Package assignment is restricted to administrators in both
`page_adminm.php:1911–1912` and `user_cluster_resource_package.rb:104–106`.

Ready for lead allocation to **implementer0** after the validator package.
Serialize edits to the same catalogs, request spec and index. Use one literal
key such as `errors.vps_count_limit_reached` via `VpsAdmin::API::I18n.message`
inside the two existing `error!` calls, with Czech and original English in
`api/lib/vpsadmin/api/locales/{cs,en}.yml`. Preserve the permission check,
admin bypass, comparison and ordinary HTTP 200 failure envelope. Leave the
allocation wrapper and validator untouched.

In `api/spec/api/resources/vps_write_spec.rb`, exercise both member actions
in Czech and English with creation permitted and the configured count already
reached. Reuse the picked-node fixtures and count the existing source VPS
for clone. Assert false status, exact localized message and no new VPS or
chain. Reset headers. Repeat the catalog, request spec, lint and diff checks
above, include the two action bodies in the final contract assessment and
use normal selected CI. No count-error example or capture was found in the
KB contracts at the revision above. The same release and rollback apply.

## Configuration channel update

The [integration approval](state.md#integration-approval) covers both
`master` branches. The lead integrates vpsAdmin first and supplies the
verified full SHA on remote `master`. **implementer1** owns the configuration
feature checkout, index, generated `flake.lock` commit, check preparation,
evidence and fixes. Read-only preflight is independent. Generation waits for
lead release and that upstream proof. The lead owns both final merges.

### Baseline and consumers

Configuration `af75ea04f72855bfd15e3713255bae48b871ea55` supersedes the
checkout's starting point `da9795ae`. Its sole change already pins
`vpsadminServices` to `72764a5559ca20894feed89fb3252c4b4742f362`
(`sha256-S7RskwogxXrOZloDDEncJFdQAqdN2isQRPgGbONhejY=`, timestamp
`1797265799`). The OOM report wrapping and PHP sidebar are in this baseline.
The [reviewed](review-packet.md) candidate
`527fb78ef65121524da11dcdf68f617ececc10ab` adds only `c110ad754` and
`527fb78ef` across the API, catalogs and specs. No migrations, dependencies,
Nix modules, UI code, client contract or node changes. Mixed API versions
can return different prose, with the same failure and rollback semantics.

In `flake.nix:69–78,106–108`, channel and role `vpsadmin` select
`vpsadminServices` from `github:vpsfreecz/vpsadmin`. The 17 direct selectors
under `cluster/cz.vpsfree/` are `containers/{ns0,ns1,ns2,ns3,ns4,prg/proxy}`
and `vpsadmin/int.{api1,api2,db,rabbitmq1,rabbitmq2,rabbitmq3,redis1,vpsadmin1,webui1,webui2,webui-dev}`.
Of these, only `int.api1` and `int.api2` import `vpsadmin/common/api.nix`
for API and supervisor processes. Both use the provider through
`common/all.nix`. API1 also enables the scheduler, rake tasks and templates.
The notification templates and separate React WebUI follow this input for
the template library and module checks respectively. Their source pins and
those interfaces stay unchanged. Limit build verification to the API hosts.

### Generation and verification

1. Refresh both defaults outside merge claims. Start with a clean feature
   branch based on current configuration `origin/master`. In `nix develop`,
   confirm active, signed Overcommit hooks and inspect
   `confctl inputs channel ls vpsadmin`, `confctl inputs ls --json vpsadminServices`
   and `confctl ls 'cz.vpsfree/vpsadmin/int.{api1,api2}'`. Expect both API hosts.
   Recheck the actual pin-to-integrated range and ancestry before generation.
2. With the verified SHA at the upstream default tip, run
   `confctl inputs channel update --commit vpsadmin vpsadmin`. Pinned ConfCtl
   `a5f0d8aa` calls `nix flake update vpsadminServices` for that unqualified
   GitHub source. It resolves the default tip and can race another push.
   If the tip moved or resolution is stale, use
   `confctl inputs channel set --commit vpsadmin vpsadmin "$verified_sha"`
   from the clean baseline. Its setter locks the exact revision and restores
   the original source declaration. Inspect partial effects before retrying.
   Keep one generated commit with the complete changelog and required hooks.
   Never hand-edit the lock or publish a stray intermediate update.
3. Check `git diff --check "$base" HEAD`, the full commit and clean status.
   Only `nodes.vpsadminServices.locked.{rev,narHash,lastModified}` may differ.
   Verify the exact SHA and compare the rest of the parsed lock, including
   staging, production, OS, Nixpkgs, module checks and both follows. Run
   `confctl inputs check-update --old-lock "$baseline" --new-lock "$final_lock"`
   on exported base and committed HEAD locks outside the checkout. This
   validates graph ancestry, independently of exact revision equality.
   Expect seconds to a few minutes with warm caches. The only workflow,
   `.github/workflows/daily-update.yml`, publishes scheduled or manual
   updates. No configuration push CI is defined. Leave that workflow alone.
4. The purely generated bump is exempt from standalone content review.
   After quick checks, give the lead the exact base/head, series, diff and
   single update stream for independent history, consolidation and migration
   assessment. Escalate substantive drift for review. Check that the candidate
   resolves `inputsInfo.vpsadmin` to the verified services pin for both hosts
   using the machine keys in `docs/operations/porting.md`. Then use one local
   `confctl build --yes 'cz.vpsfree/vpsadmin/int.{api1,api2}'` batch on the
   committed candidate to verify both API variants. Allow several minutes
   to tens of minutes depending on substitutions. The lead coordinates
   monitored execution for long or uncertain checks. Stop and diagnose
   unexpected local kernel builds. Return commands, results, effective input
   revisions, both generation paths, retained roots and gaps to the lead.
   Keep execution evidence in this session. No project documentation change.

If configuration advances, reassess from its fresh lock. An identical pin
needs no duplicate commit. Never downgrade a newer pin or replace a divergent
one silently. Report it to the lead. Recheck changed inputs and affected
coverage. Publish and verify the feature ref, capture the final comparison
and check the complete series before each approved fast-forward. Use one
short merge claim at a time through the fresh target check, merge with hooks,
SSH push and remote proof. Release before repairs or follow-up checks.
Verify the final remote configuration lock against the integrated SHA.
No machine reservation, copy, dry activation or deployment. If later
authorized, restore the previous compatible pin with a new generated
channel commit, preserving published history.
