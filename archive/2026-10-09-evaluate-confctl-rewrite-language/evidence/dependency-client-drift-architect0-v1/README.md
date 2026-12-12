# Generated vpsAdmin client drift

Architect0 source investigation, 2026-10-16. This is preparation for committed
client review, not independent mandatory review or a compatibility test result.
No product test, build or network operation ran during this investigation.

Compare client baseline `1d9240f3d27b5831baf3694baab5fe06294875d8` with the
uncommitted generated `client/` tree in `vpsadmin-go-client-dependencies`.
Generator `3883cd825b770722117e7ae9557856b2b215dbb7` used the captured v7.0
schema SHA256 `0eff1941670f0a7b344e6c9c8fb67c936c2bcf8f3ce19e1cfcfd1ce880d93fb8`.
The [root adoption receipt](../dependency-implementation-root-v1/regeneration-adoption.json)
binds the output. The complete [inventory](inventory.json) matches all 682
current Go files against root's emitted-file manifest and records every added,
removed, modified and unchanged path. It uses textual declaration/reference
scans, not a Go type checker. README prose and repository metadata are outside
that generated-file census.

## Complete census and disposition

| Go files | Count |
| --- | ---: |
| Baseline | 648 |
| Current emitted tree | 682 |
| Added | 84: 30 resources, 53 actions, `i18n.go` |
| Removed | 50 |
| Modified | 476: 469 actions and 7 other files |
| Byte-identical | 122 |

The census finds exported struct-field changes in 55 common files: 53 action
files, `client.go` and `resource_node.go`. It finds no changed types for retained
normalized struct fields and no changed existing action `Path` literals. These
facts do not cover every possible Go source compatibility change. New fields
can also affect external unkeyed struct literals.

Keep the exact emitted v7.0 set. Do not restore obsolete generated files, patch
`client/` by hand or add compatibility shims. The generation is broader than a
context-only update: document the following source changes in the actual client
review/publication material and preserve consumers pinned to the older client.
No server migration, downstream pin change or deployment follows from this
investigation.

## Removed files: stale outputs, with a public source surface

All 50 emitted-absent files are absent from the captured schema's resource/action
set. The 292 exported type/top-level constructor declarations they contain have
no token references from surviving baseline client Go files. Baseline `client.go`
already has no `AuthToken`, `SessionToken` or `VpsConfig` fields; surviving
resource wrappers likewise omit the removed Cluster/User actions. The 39
removed action files contain 12 v5.0 and 27 v6.0 paths. Examples are
`/v5.0/auth_tokens`, `/v6.0/session_tokens`, `/v6.0/vps_configs`, old User TOTP
management and Cluster.AuthorizeMigrationKeys.

That supports stale, disconnected generation outputs rather than a v7 downgrade.
It does not make deletion universally harmless: callers can directly construct
exported orphan actions/types. Those callers must retain their pin or move to a
supported API explicitly. Modern `auth_token_resource_token*` login helpers and
`UserSession` remain; they are distinct from the removed management resources.
The full 50-file list and old action paths are in the inventory and root receipt.

## Reachable schema changes

These are real generated API changes, not explained by the orphan cleanup:

| Current generated consumer surface | Change confirmed against captured schema |
| --- | --- |
| `NewsLog.Create/Update` input | `Message`/`SetMessage` removed; `EnMessage` and `CsMessage` replace them. Output `Message` remains, with localized fields added. |
| `Node.Update` input | `Cpus`, `TotalMemory`, `TotalSwap` and their setters removed. |
| `SecurityAdvisory.NodeStatus.Create/Update` input | `Note`/its setters removed; localized notes and `ExpectedContentRevision` added. |
| `SecurityAdvisory.NodeStatus.Create/Index/Update` output | `NodeId`, `NodeName`, `Note` removed; a Node association and localized notes added. |

Other additions include IP-release resources, node kernel/software/eBPF/sysctl
resources, PasswordChangeLog and WebuiUserSetting. All field deltas are listed
in the inventory. These changes lie outside confctl's finite read-only gen-data
resource calls, but an upgrade must not be advertised as generally source
compatible with baseline1d9240.

## Separate generator and helper drift

The approved `068..3883` generator unit changes the Go README, integration spec
and action/request/response templates. It adds typed `CallContext`, raw
`CallRaw`, Background delegation from `Call` and matching no-input conveniences.
Validation/serialization/HTTP dispatch have one owner; raw returns status/body
without typed decoding. Typed malformed envelopes fail safely. Context spans
body reads, and no retry is added. Root's accepted G-F1 correction puts body
ownership after the `http.Client.Do` error/context branch: rejected redirects
must not double-close bodies already closed by net/http. Sixteen redirect cases
belong to that correction; root's generated integration suite passed 10 examples.
The original G-F1 finding and direct step9 disposition remain separate records.

Regeneration also imports changes already present in generator068, which were
not present in client1d9240:

- `i18n.go`, client language/header configuration and translated auth/validation
  diagnostics. Default language remains English and no language header is sent
  without configuration.
- `NewValidationError()` becomes `NewValidationError(client ...*Client)`.
  Ordinary zero-argument calls still work, but assignment to a
  `func() *ValidationError` value does not. The exported ValidationError struct
  layout is unchanged. Its new internal language association uses sync.Map,
  unsafe uintptr keys and a runtime finalizer; this is inherited generator
  code, and belongs in the complete generated-client review.

Token convenience helpers still default to renewable_auto/300, discard
`valid_to`, and own their recursive known TOTP/reset flow without context-aware
auth conveniences. Confctl must keep using lower-level generated actions.
Legacy low-level request helpers still use Background.

Captured schema also changes the OAuth revoke URL from
`http://api.test/_auth/oauth2/revoke` to
`https://auth.vpsfree.cz/_auth/oauth2/revoke`. Existing origin enforcement is
unchanged: an external origin still needs explicit `AllowOAuth2Origin` from its
caller. Do not add an implicit allow-list entry. This is a public helper change,
but confctl's token-auth adapter does not use OAuth.

## Finite confctl consumer handoff

Inspected authored `confctl-dependencies/internal/gendata/{auth,vpsadmin}.go`
uses the following generated surface, all present in the actual output:

| Adapter responsibility | Generated interface and retained rule |
| --- | --- |
| Client/transport and installed token | `New`, `SetHTTPClient`, `SetExistingTokenAuth`; retain caller context, timeout, TLS, same-origin and no-replay policy. |
| Credentials | `NewAuthTokenResourceToken(c).Request.Prepare()`, selected User/Password/Lifetime/Interval fields, then `CallRaw`. Keep fixed/60 and omitted scope, whose captured default is all. |
| Known MFA/reset | Token.Totp Token/Code and Token.ResetPassword Token/NewPassword1/NewPassword2, then `CallRaw`. Captured TOTP code is unprotected; both reset passwords are protected. Preserve the shared prompt owner, next-action sequence and returned expiry. |
| VPS | `Vps.Show.Prepare().SetPathParamString("vps_id", ...)`, meta includes `node__location__environment`, then `CallRaw`. |
| Lazy association resolution | Node.Show, Location.Show and Environment.Show using their corresponding path IDs, only for an actually unresolved consumed association. |
| Networks | `Network.Index.Prepare().CallRaw()` with nil input: one unfiltered request, no new pagination loop. |

Auth and consumed Vps/Node/Location/Environment action structs retain their
existing fields. Network.Index adds Enabled/UsableFor input and
AvailableToUsers/Enabled/OwnedUnassigned output fields; the adapter's nil input
and finite raw projection do not select them. No removed constructor, write-side
schema setter, localization feature or OAuth helper is used by this adapter.
`RawResponse.StatusCode` and `Body` support the intended explicit HTTP/API
classification and missing/null/exact-number handling.

This establishes static call-surface fit only. The subsequent lead checkpoint
reports generated-client compile/vet/format/whitespace passing, and imp3's
`actual-generated-static-v1` requires no change to its frozen 14 paths. Root also
reports generator CI run38818584734 successful at3883, plus i18n/RuboCop passing.
These are root-reported results, not checks run by this investigation. Imp3's
actual-client auth/expiry/cancellation/raw projection/association/ordered-request/
partial-file tests remain the owners of consumer runtime evidence. No new
adapter API, generic interpreter or source shim is indicated by this inventory.
No deployed API or live credential operation was observed.

As a representative existing consumer, committed terraform-provider-vpsadmin
`29b47dd96c292dfa35412c8a5f21f8383cf90ddc` pins exact client1d9240. Its
`get-token/main.go`, `vpsadmin/config.go` and `vpsadmin/resource_vps.go` use the
retained token helper/configuration and generated VPS actions. A search found
no uses of the named removed surfaces above. This was source inspection, not
a provider compile or exhaustive claim about external consumers; its pin stays
unchanged.

## Remaining release boundary

Root's generation itself passed, but its first module-byte equality wrapper
failed before copy: the generator emits the module path while the repository
also declares its existing `go 1.16`. Root retained that directive and adopted
the already successful output without regenerating or editing generated files.
The [failure/disposition](../dependency-implementation-root-v1/regeneration-module-guard-v1-failure.json)
remains distinct from generation success. Neither the directive nor source
inspection proves a Go1.16 runtime/compiler test.

The client remains uncommitted/unpublished at baseline1d9240 in this checkpoint.
Explicit generated-code licensing is unanswered; publication/adoption and core
API checkpoint3 remain held. Root owns the eventual committed client review
(including inherited helper drift), compatibility README, actual public version
and core acceptance. Core assembly remains e02b86fa; accepted b8/config375 and
old pins remain intact. See the owning
[dependency design](../../dependency-simplification-design.md) for sequencing,
acceptance and rollback.
