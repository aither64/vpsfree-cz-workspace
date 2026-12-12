# vpsAdmin Go client fit for gen-data

Message ID: imp2-vpsadmin-client-fit-af07b553-a3d6-4c42-82af-56db1b789788. Source-only assessment, 2026-10-15. Incorporates lead's
clarification: preserve user/API behavior, not every Ruby HaveAPI internal.

**Yes: for a supported server using the generated reset_password/totp flows,
the existing public client plus a small auth, cancellation, expiry, transport
and data adapter can serve normal gen-data.** Use normal generated actions;
delete the custom descriptor/validator interpreter. Do not move that interpreter
into the SDK or make it an upstream prerequisite. Context/raw-result conveniences
would simplify the adapter but are not the only feasible path. No application
change or bounded compatibility decision is enacted by this assessment.

## Current API versus framework compatibility

| Category | Source-established fact and proposed boundary |
| --- | --- |
| Supported generated auth schema | At public HEAD1d924, token Request/Renew/Revoke, reset_password and totp exist. Reset inputs are new_password1/new_password2/token; TOTP is code/token. Repeated known steps work. This establishes the pinned SDK schema; no deployed server was queried to prove it offers only those steps. |
| User/API behavior to preserve | Correct ordinary Nix values; credentials and supported MFA/reset; protected input and cancellation; fixed60 token request and expiry; total timeout/no redirects/no replay; auth-before-inventory, ordered VPS/member calls, one network response, and actual partial-file effects. |
| Ruby/framework generality | Arbitrary device actions/ordered field descriptors, runtime route/method/namespace/header negotiation, version-warning machinery and Ruby Params/regex behavior are broader source-derived fixture coverage. Propose generated schema plus explicit unknown-step refusal, not a generic interpreter. Record this bounded compatibility choice. |
| Data safety | Missing/null consumed data must not silently become SDK zero/empty values. Preserve legitimate nullable output or refuse missing required data before opening that file. Retain association order and resolved-versus-unresolved handling for the finite consumed chain. |
| Out-of-schema/malformed cases | Clean refusal is a bounded option for wrong primitive types, unrelated malformed fields, exotic descriptors or values beyond supported SDK range. Numeric4.0/4e0 equivalence and any real large-ID requirement need an explicit decision if valid deployed data uses them; synthetic acceptance alone is not production evidence. |

The old G2 brief's stdlib-only/no-generated-client implementation choice is
reopened by the user's maintained-library direction. Architect0 owns the revised
brief and disposition of the broader descriptor/malformed-data cases. Preserve
historical Expected/captures and old failed results; no silent requirements drop.

## Exact source, pin, maintenance and licensing

- Confctl source read at **b8a8f4bc8c0e156f284e0009c460270cd5247ceb**, tree
  120640d7280b1509345d55f80b65255fe3ee9456. Current design/reset/G2, the five
  assigned provider/projection files and relevant auth/description/bindings/
  provider/projection/file/warning tests were inspected. No active worktree edit.
- Current public client is **1d9240f3d27b5831baf3694baab5fe06294875d8**, tree
  838ee6856ad2e626bf1c06fe9d209c522dfab830, verified by official GitHub API at
  **2026-10-15T19:58:11Z** and the already-present canonical object. Stale local
  bare HEAD45a5170 was not the comparison source.
- Official default-head commit date **2026-06-04T06:55:14Z**, security-advisory
  regeneration; repository unarchived/undisabled, pushed
  **2026-09-01T19:37:18Z**, zero open issues, no listed tags/releases at inspection.
  A September push is not proof of a September default release or maintenance
  SLA. Reuse lead's [upstream-maintenance.json](upstream-maintenance.json).
- Official proxy metadata GET200 resolves the exact commit to
  **v0.0.0-20260604065514-1d9240f3d27b**, with matching Origin.Hash and June4 Time.
  [Metadata][proxy]. This is an available candidate pin, not a module edit/build.
- [go.mod][sdk-mod] is module path plus **go1.16**, without requirements or
  replacements. Every committed Go import is stdlib: **zero third-party direct
  or transitive runtime modules** at this pin. No go.sum or committed Go tests.
  The directive does not select an obsolete compiler; confctl's toolchain stays.
- **License grant not identified at this snapshot:** GitHub license=null and
  /license404; actual complete tree has no LICENSE/COPYING/NOTICE-named file or
  matching grant/copyright text in source/README/go.mod. This does not prove no
  separate owner policy exists. Record normal upstream license clarification;
  do not infer a grant from HaveAPI's license or request user approval here.
  There are no third-party runtime module licenses to aggregate at this pin.

## Actual public APIs and a small adapter

| Area | What exists and how to use it |
| --- | --- |
| Construction/HTTP injection | `client.New(url)` performs no I/O. `SetHTTPClient(*http.Client)`, `SetTimeout(time.Duration)` and exported Authentication exist; default is http.DefaultClient. One invocation-local instance at fixed https://api.vpsfree.cz. [client.go181–299][sdk-client] |
| Token request | `SetNewTokenAuth(*TokenAuthOptions)` defaults to renewable_auto/300, mutates missing options, sends Scope, and discards returned ValidTo. Prefer public `NewAuthTokenResourceToken(api).Request.Prepare()` and NewInput setters for User/Password/Lifetime=fixed/Interval=60, leaving Scope unset. Output already exposes Complete/NextAction/Token/ValidTo. This preserves expiry without cloning requests. [auth41–95][sdk-auth], [request178–196][sdk-token] |
| MFA/state | Public Totp and ResetPassword actions accept the fields above; convenience helper loops recursively over those known actions. Use a small explicit loop with existing protected Prompt, step token, cancellation and no failure-reprompt. Keep expiry/credentials in invocation memory; one reauthentication before a strictly expired pending call, equality unexpired. Auth steps must not attach the old installed token; install only the complete token. No response-triggered replay, persistence, background renewal, implicit logout/revoke or extra UserSession call. [auth18–39,97–198][sdk-auth] |
| VPS/member requests | `api.Vps.Show.Prepare()`, SetPathParamString/Int, `NewMetaInput().SetIncludes("node__location__environment")`, Call. Generated route is /v7.0/vpses/{vps_id}; Node/Location/Environment Show are available. Repeated IDs still request repeatedly, with lazy finite member resolution and no cross-row cache. [VPS144–247][sdk-vps], [Node77–124][sdk-node] |
| Network/pagination | Network.Index/List alias one action, route /v7.0/networks. Optional FromId/Limit/Location/Purpose inputs; nil Input/MetaInput adds no filters. One Call means one response, no pagination or action-state polling. Keep server row order and G1's4-then6 grouping. [network14–17][sdk-network-resource], [index87–203,218–374][sdk-network] |
| Cancellation/timeout | No CallContext/public context argument; runtime uses http.NewRequest. SetHTTPClient can host a small invocation-owned Transport wrapper combining invocation cancellation with the request's timeout context. Keep the combined context alive through body read/Close, not just RoundTrip return; do not replace/discard the timeout. HTTP Client.Timeout=60s supplies the total request/body budget. Optional upstream context calls remove this glue. [request170–258][sdk-request] |
| Origin/transport | Existing relative-action origin guard rejects authority/userinfo/cross-origin and handles default ports. Configure trusted TLS, HTTP(S)-only ProxyFromEnvironment, fresh HTTP1/non-pooled transport, no HTTP2, and refusal of every redirect. Default http.Client behavior alone is insufficient. Standard client configuration and one wrapper suffice; no new HTTP engine. [request13–168][sdk-request] |
| Errors | One Do/read/Close, no explicit library retry. HTTP status is not classified; status=false is normally a response, not Go error. Convenience auth includes server Message and raw underlying errors propagate. Generated success assumes nonnil Envelope/Response. Retain redacted error categories/context identity; guard malformed success and HTTP403/400/404/redirect behavior at the narrow response boundary before SDK dereferences. Never log raw credentials/body/URL/error reflections. [request197–258][sdk-request], [VPS227–235][sdk-vps] |

Generated token fields are concrete: `auth_token_resource_token_action_totp.go`
Code/Token; `..._reset_password.go` NewPassword1/NewPassword2/Token. Fixed
X-HaveAPI-Auth-Token and supported v7.0 routes come from this schema. Mutable
invocation.Path exists but does not justify retaining arbitrary route/namespace
negotiation. Unknown future MFA/actions should fail clearly until the supported
SDK is regenerated or another bounded decision is selected.

## Raw/presence boundary: correctness without a generic resolver

Typed Node.Id/Network.Prefix/IpVersion are int64; Name/Domain/Address are strings;
associations are typed pointers. int64 preserves integers above2^53 within its
range, but rejects larger values and4.0/4e0. Missing/null scalars collapse to
zero/empty. Eager decoding touches unrelated fields and drops `_meta`.
[VPS77–142][sdk-vps], [Node77–124][sdk-node], [Network185–216][sdk-network].

For ordinary valid data, a finite adapter can retain raw status/body alongside
the normal generated Call through the injected Transport, with **one HTTP
request**. Close the original body correctly and give the SDK its buffered body;
keep capture invocation-local/sequential, never global. Validate required
status/payload before generated code's nil dereferences. The SDK still owns
action construction/execution and ordinary decoding; finite raw mapping owns
only consumed scalar presence/null and node/location/environment `_meta`.

Do not re-marshal a typed struct to recover presence, accept partial structs
after a decode error, or issue another request to recover metadata. Map included
members directly; call the known generated Show only when reached/unresolved.
Clean refusal on eagerly decoded unrelated malformed data is a bounded option.
Only if broad out-of-schema acceptance is explicitly retained is an upstream
opt-in raw decode mode necessary. This does not require runtime descriptions.

Existing DoQueryStringRequest/DoBodyRequest can decode into *json.RawMessage;
that shows a raw-result convenience can share existing code. It is not a reason
to retain our dynamic client behind a nominal SDK import.

## Bounded decisions for architect0/lead

1. Replace two OPTIONS discoveries, dynamic major/minor warning, aliases/routes/
   namespace/header discovery with the generated pinned schema. This changes
   internal request traces; retain actual auth-before-inventory/action/file order.
2. Support generated repeated TOTP/password-reset flows; reject an unknown next
   action. Arbitrary synthetic device/multi-field challenge coverage is a
   broader contract decision, not evidence an interpreter must be preserved.
3. Delete generic Ruby Params/validator/regexp/alternate-datetime machinery.
   Use typed inputs and API validation; keep a few explicit stable credential/
   confirmation checks if required. This changes exotic-descriptor no-dispatch
   fixtures; record it rather than recreating their machinery upstream.
4. Preserve real nullable consumed values and fail closed on required missing
   data. Decide separately on valid numeric4.0/4e0, actual supported ID bounds
   and source-permitted wrong-type primitives. Never replace null with0/empty.
5. Malformed HTTP/JSON/envelopes must return a safe failure before writing that
   file. Exact old internal error wording and malformed unused-field acceptance
   need not become a second API parser. Correct outputs/effects remain contracts.

No live server was queried. These proposals distinguish ordinary generated
schema support from broader Ruby/framework behavior; none is silently enacted.

## Small upstream gaps, removable code and future checks

If accepted upstream, add **context-aware calls** and **optional raw body/status
with clean malformed-envelope errors** while preserving existing typed APIs.
These remove adapter glue, not prerequisites for a descriptor framework. Do not
port ordered description/validator/coercion/auth-interpreter code into the SDK.
HaveAPI owns `clients/go/template/{request,client,action,response}.go.erb`;
regenerate vpsAdmin client rather than hand-patching client/ (its AGENTS forbids
manual generated-file edits). Local generator source06865bb847a564fe20e59ea6d72856c2f01a82e3
confirms those templates; no fresh generator-head claim is made.

Physical non-test LOC: auth.go797 + vpsadmin.go681 + description.go213 +
bindings.go26 = **1,717 lines**. With the bounded decisions, roughly
**1,450–1,600 existing lines** can be deleted/replaced; estimate200–400 adapter/
policy/data lines with today's SDK, potentially less with context/raw helpers.
This is a rough source estimate, not a committed net-deletion guarantee.
Retain/move scalarText/rubyFloatText (auth39–92,54 lines) used by projection,
and inventory/primitive mapping (vpsadmin531–594,64 lines) as needed.
Keep generate.go330, files.go97, shared Nix formatter and meaningful operational
fixtures. Protocol-warning removal follows the discovery decision; preserve
other checked output/error boundaries.

Future acceptance should exercise actual generated actions through fake HTTP/TLS:
credentials, TOTP/reset and repeated known steps; expiry/no replay; cancellation,
body timeout/origin/redirect safety; consumed null/missing fields and members;
ordinary exact Nix values/order; auth-before-inventory/network-no-inventory and
All partial-file effects. Keep complete projection before .new open, open before
render, LF/single close/rename/no mkdir/residue and containers saved before any
network work. Reclassify descriptor-only private-function fixtures under their
explicit decisions; they are not a reason to retain the private functions.

## Scope and handoff

Current/env/trusted session and native thread01a131f1-0c90-7620-8b44-f0da5e67383b
match; native Sol/xhigh and live roster67 retains implementer2/workspace_write.
Effective danger-full-access was supplied by current environment/developer,
not an agent override. Applicable workspace/repository guidance was read.
Committed-source/import/LOC inspection and official GitHub/proxy GETs only;
no sandbox/network block. One malformed preliminary bare grep returned128;
corrected scoped license-text search returned1/no matches. No code execution,
tests/build/module command, clone/fetch, package action, new /tmp/raw-source
copy, source/index/ref/worktree or production API/credential action. Only this
report is written; lead metadata/prior evidence remain unchanged. No independent
review certification or adoption readiness. Architect/lead own next source and
bounded decisions; state/portal integration remains lead-owned. Session open.

https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/

[sdk-mod]: https://github.com/vpsfreecz/vpsadmin-go-client/blob/1d9240f3d27b5831baf3694baab5fe06294875d8/go.mod
[sdk-client]: https://github.com/vpsfreecz/vpsadmin-go-client/blob/1d9240f3d27b5831baf3694baab5fe06294875d8/client/client.go#L181
[sdk-request]: https://github.com/vpsfreecz/vpsadmin-go-client/blob/1d9240f3d27b5831baf3694baab5fe06294875d8/client/request.go#L13
[sdk-auth]: https://github.com/vpsfreecz/vpsadmin-go-client/blob/1d9240f3d27b5831baf3694baab5fe06294875d8/client/auth_token.go#L18
[sdk-token]: https://github.com/vpsfreecz/vpsadmin-go-client/blob/1d9240f3d27b5831baf3694baab5fe06294875d8/client/auth_token_resource_token_action_request.go#L178
[sdk-vps]: https://github.com/vpsfreecz/vpsadmin-go-client/blob/1d9240f3d27b5831baf3694baab5fe06294875d8/client/resource_vps_action_show.go#L77
[sdk-node]: https://github.com/vpsfreecz/vpsadmin-go-client/blob/1d9240f3d27b5831baf3694baab5fe06294875d8/client/resource_node_action_show.go#L77
[sdk-network]: https://github.com/vpsfreecz/vpsadmin-go-client/blob/1d9240f3d27b5831baf3694baab5fe06294875d8/client/resource_network_action_index.go#L87
[sdk-network-resource]: https://github.com/vpsfreecz/vpsadmin-go-client/blob/1d9240f3d27b5831baf3694baab5fe06294875d8/client/resource_network.go#L14
[ours-auth]: https://github.com/vpsfreecz/confctl/blob/b8a8f4bc8c0e156f284e0009c460270cd5247ceb/internal/gendata/auth.go#L108
[ours-description]: https://github.com/vpsfreecz/confctl/blob/b8a8f4bc8c0e156f284e0009c460270cd5247ceb/internal/gendata/description.go#L97
[ours-provider]: https://github.com/vpsfreecz/confctl/blob/b8a8f4bc8c0e156f284e0009c460270cd5247ceb/internal/gendata/vpsadmin.go#L131
[proxy]: https://proxy.golang.org/github.com/vpsfreecz/vpsadmin-go-client/@v/1d9240f3d27b5831baf3694baab5fe06294875d8.info
