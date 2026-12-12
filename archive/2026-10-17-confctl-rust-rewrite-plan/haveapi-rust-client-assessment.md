# HaveAPI Rust client generator assessment

Status: **COMPLETE — read-only source assessment, 2026-10-18.** This is a
proposal alongside the active confctl rewrite, not an expansion of its accepted
implementation scope. No project files, worktrees, branches or registrations
were changed; no generator, API call, build or test was run.

## Recommendation

A HaveAPI Rust client generator would be useful, particularly if more Rust
tools will consume vpsAdmin. A separate follow-up should provide a reusable
HaveAPI Rust runtime and a generated typed vpsAdmin client crate. Keep the
confctl rewrite moving with its small API adapter, verify it against the captured
Ruby behavior, then extract the protocol code once the reusable client proves
the same behavior. Code generation saves writing hundreds of action, request and
response types. Authentication, pagination, errors and cancellation still need
runtime code and tests.

Confctl's gen-data path needs token authentication, two data actions and a small
set of nested output fields. Keep those components separate from file generation
so they can move into the shared client later, without adding an SDK framework
to confctl. This allows the rewrite to proceed with bounded acceptance and release
dependencies, at the cost of a later adapter migration and possible temporary
duplication.

## Sources and limits

All project source came from canonical bare Git objects, without fetching or
consulting another session's checkout. These are locally available revisions,
not a statement about current production or the latest upstream release:

| Label | Repository / exact revision | Relevant source |
| --- | --- | --- |
| H | haveapi `06865bb847a564fe20e59ea6d72856c2f01a82e3` (stored origin/master; local master differs) | `README.md`, `doc/{protocol,create-client,typed-input-validation}.md`; `clients/go/` generator/templates/specs; Ruby communicator and server pagination |
| G | vpsadmin-go-client `1d9240f3d27b5831baf3694baab5fe06294875d8` | `README.md`, `go.mod`, generated `client/{client,request,response}.go` and `resource_network_action_index.go` |
| V | vpsadmin `ff730be468e366ee346dc6d02dc0fe57c3f8677c` | `README.md`, `client/README.md`, `api/lib/vpsadmin/api/resources/network.rb` |
| R | confctl `cc40679d267165aecfa569128438bb55fe910268` | `lib/confctl/cli/gen_data.rb`, `Gemfile.lock`; retained M0 evidence described in [design](design.md) and [core inventory](inventory-confctl.md) |

Repository AGENTS and relevant development/release guidance were read from the
same objects. R locks haveapi-client 0.29.8, vpsadmin-client 4.2.1 and
vpsfree-client 0.19.0. H is newer source context, not a substitute for that
locked runtime's executable M0 behavior. No current-source tests were executed.

## What already exists, and what can be reused

HaveAPI uses its own JSON self-description returned by HTTP OPTIONS, not an
OpenAPI document. `OPTIONS /?describe=default`, explicit API-version description,
resource/action trees, aliases, paths/methods, input/output layouts and namespaces,
parameters, authentication and metadata are defined in H `doc/protocol.md`.
Protocol version and application API version are separate concepts. An
authenticated description can be filtered by permissions; an anonymous export
is not necessarily a complete client schema.

H `clients/go/lib/haveapi/go_client/generator.rb` calls the Ruby
`HaveAPI::Client::Communicator#describe_api`, builds an `ApiVersion`, then renders
ERB files. Its model is already Go-specific: `Action`, `InputOutput`, parameter
handlers and naming utilities carry Go types and generated names. Adding Rust
is feasible but is not merely selecting another template directory. Reuse the
description acquisition and protocol knowledge; introduce only the shared,
language-neutral description representation actually needed by both backends.
Do not first rewrite the working Go generator wholesale.

Concrete reusable precedents:

- `parameters/{typed,resource,association}.rb`: primitive mapping and resource
  associations; `metadata.rb` and `input_output.rb`: layouts/namespaces.
- `utils.rb`, `resource.rb`, `action.rb`: deterministic naming, collision handling,
  aliases, safe file components and source-literal escaping. Rust needs its own
  keyword/collision/literal rules, with the same hostile-description test intent.
- `template/authentication/{basic,token,oauth2}.go.erb`: protocol flows to port,
  not Rust implementations. Token generation includes server-described custom
  steps, callback inputs, token placement and revocation. OAuth2 support is not
  proof of a complete interactive OAuth2 authorization implementation.
- `spec/integration/generator_spec.rb`, `spec/support/test_server.rb` and
  `servers/ruby/test_support/client_test_server.rb`: local server plus generated
  compilation/request tests. Cases cover naming collisions, path escaping,
  authority changes, trusted OAuth2 origins and malicious description content.
  `.github/workflows/clients-go-rspec.yml` runs the Go generator suite.

G contains 648 generated Go files. Its module imports as
`github.com/vpsfreecz/vpsadmin-go-client/client`; `go.mod` declares Go 1.16 and
no separate HaveAPI runtime dependency. The generator copies transport, envelope,
auth and conversion code into each generated package alongside resource actions.
README documents regeneration from a live API URL. It does not supply a checked
description/provenance bundle sufficient to reproduce that exact generation.
Its repository guidance identifies `go test ./...` primarily as compilation,
with no existing `*_test.go` suite. Do not treat the generated client's existence
as full protocol or regeneration proof.

## Proposed Rust boundaries

| Component | Responsibility | Explicit exclusions |
| --- | --- | --- |
| HaveAPI runtime crate, proposed `haveapi-client` under `haveapi/clients/rust/` | Async HTTP, origin/path policy, wire namespaces/envelopes, auth state, cancellation, response errors, shared parameter encoding and description types | No vpsAdmin resource names, terminal input/output, Nix files or application exit policy |
| Rust generator under `haveapi/clients/rust/generator/` | Read a pinned HaveAPI description, validate it, emit deterministic Rust types/action descriptors and provenance | No generation in consumer builds; no credentials in generated files; no server discovery needed to compile a client |
| Generated crate in proposed new repository `vpsfreecz/vpsadmin-rust-client` | Versioned resource/action methods, typed inputs/outputs and domain documentation; depend on the runtime | No copied HTTP/auth runtime; no hand patches to generated files |
| confctl adapter | Select its required calls, drive its single input broker, map errors and cancellation, write existing Nix data formats | No full SDK generator or second prompt/terminal owner |

Names and repository creation are proposals, not reservations or authorization.
The first generator may remain Ruby maintenance tooling, reusing the existing
communicator and ERB approach. That adds no Ruby to generated Rust consumers or
confctl's packaged runtime. A Rust generator executable is optional later work,
not a prerequisite for a Rust client. Prefer ordinary async typed actions and
explicit request builders; no dynamic resource DSL is required for generated
vpsAdmin access.

## Protocol and type work that generation does not remove

| Concern | Evidence / required Rust decision |
| --- | --- |
| Discovery/version/permissions | H communicator and protocol description distinguish default/explicit versions and role-filtered schemas. Pin protocol/API version and description digest; reject incompatible protocol majors and unsupported description constructs. State the role/plugin profile used to export vpsAdmin. Do not bake one machine's base URL into all clients. |
| Authentication | Token request may return `complete`, `next_action` and a continuation token. Runtime needs a cancellation-aware state machine; caller supplies protected/challenge input without library stdin access. Typed generated known steps alone cannot preserve confctl's arbitrary server-described prompt fields. Retain a bounded description-driven challenge representation for that path, or explicitly document/test a narrower SDK capability. Redact credentials/tokens in errors and Debug. |
| Pagination | H `Actions::Paginable` describes `from_id`/`limit`; ActiveRecord pagination uses greater-than or less-than IDs depending on action. G network Index exposes those inputs but its Call performs one request. No generic automatic page iterator is established by the generator. Implement a pager only for a qualified ordering/cursor contract, with non-advancing cursor and cancellation checks. Do not invent offset/page-number semantics or silently alter confctl's current list request. |
| Omitted/null/default | H requires omitted versus explicit null distinction; GET null uses an empty value, JSON null remains null. Rust input builders need `Unset / Null / Value(T)` where nullable, not `Option<T>` that collapses both. Preserve explicit false/0/empty string. Apply server defaults by omission, not a guessed generated value. |
| Primitive types | H includes String/Text/Integer/Float/Boolean/Datetime with strict wire rules. Choose integer range deliberately; a Rust integer type must not silently truncate Ruby values. Validate finite floats and the documented date-only/ISO datetime forms; not every valid HaveAPI datetime is RFC3339. Rust typed builders can reject invalid Rust values without reproducing all dynamic-language coercions. |
| Partial outputs/associations | Resource output may be just ID/label, while `_meta[includes]` expands nested data and permissions can hide fields. Do not deserialize every association into a fully required Show struct. Use explicit partial/optional association representations; confctl validates its needed node/location/environment fields before writing files. Unknown additive fields need forward-compatible handling. |
| Unsupported/custom types | H `Parameter.new` can return nil; `InputOutput` compacts the result, and the generic typed handler excludes Custom. Rust must fail generation for unsupported required shapes or use an explicit documented JSON representation, never silently omit fields and claim completeness. Array/hash/extra metadata layouts require schema fixtures rather than an assumed OpenAPI mapping. |
| Errors | G returns transport/decode error separately from `Envelope.Status/Message/Errors`; callers must check both. Rust should represent HTTP, malformed response/protocol, auth, API status=false and field errors distinctly, retaining safe diagnostic context. An HTTP 200 does not prove action success, and a valid error envelope on non-2xx should not be discarded. No automatic retry of a mutating action without an idempotency contract. |
| URL/HTTP behavior | Port current origin/path/segment-escaping intent, not unreviewed template code verbatim. Description URLs are untrusted; neither redirects nor generated paths may silently move credentials to another origin. Test non-root base paths, TLS, custom transport and timeouts/cancellation without live credentials. |
| Metadata/blocking/localization | H describes global/object metadata and optional blocking ActionState IDs. Go emits operation polling helpers; Rust must implement/test them before claiming that capability. Preserve labels/protected flags for auth prompts and optional language headers. These generic features exceed confctl gen-data's immediate needs. |

No dependency versions or MSRV for a separate library were qualified in this
assessment. Confctl's accepted reqwest/serde/toolchain choices are a useful
starting point, not an automatic public SDK support promise.

## The actual confctl subset

R `lib/confctl/cli/gen_data.rb` has three command leaves but only two data
operations. It prompts for user/password and described token challenges, obtains
a token with lifetime `fixed` and interval 60, and memoizes the client for `all`.

1. For each selected machine with a container ID, call VPS Show with
   `meta.includes = "node__location__environment"`. Read node ID/name/domain_name,
   location domain and environment domain; combine these with confctl machine
   naming to write `data/vpsadmin/containers.nix`.
2. Call Network List, select IP versions 4 and 6 and preserve address/prefix
   data/order; write `data/vpsadmin/networks/containers.nix`.
3. `all` runs containers then networks. Preserve `.new`/rename behavior, prompt
   streams/echo, failure ordering and M0 results. The library must not own these
   files or turn a partially completed command into an all-or-nothing transaction.

Current V network Index uses `with_pagination(...order(:id))`; H only applies
limit when supplied. This is evidence to examine paging precisely, not proof
that the locked Ruby client auto-fetches pages. The accepted M0 trace remains
the authority for confctl behavior. Its owned fake HTTP endpoint and narrow Ruby
transport injection are reusable test ideas, not production endpoint seams.

## Bounded follow-up sequence and acceptance

1. **Freeze a schema/test contract in HaveAPI.** Add offline sanitized
   description fixtures for primitive/null/layout/association/auth cases and a
   documented vpsAdmin export profile. Record protocol/API versions, server and
   generator revision, language, role/plugin profile and content digest. Do not
   require authenticated production discovery in CI.
2. **Implement the runtime first.** Port the confctl-proven subset into the
   owning HaveAPI crate with injected HTTP transport/local server tests. Keep
   stable application-facing errors and UI ownership. Add broader auth/paging/
   blocking support only with explicit capability tests; publish no claim of
   full HaveAPI support before those pass.
3. **Generate a small Rust fixture client, then the full selected vpsAdmin
   description.** Test deterministic output/no diff on regeneration, safe names
   and literals, null/omission bytes, partial association decoding and generated
   compile checks. Track a generated-file manifest so removed actions remove
   only generator-owned files. Do not rely on the existing Go writer's per-file
   `.new` rename to remove stale outputs automatically.
4. **Create/version the generated vpsAdmin repository only when approved.**
   Keep schema/provenance, generated source, runtime dependency constraint and
   regeneration command together. Generated API changes follow the crate's
   compatibility policy; HaveAPI protocol, vpsAdmin API and crate versions stay
   distinct. Initial Git-revision consumption is possible before registry
   publication. HaveAPI's existing release procedure requires explicit approval
   to publish a new version; adding Rust to its shared `make version/release`
   workflow needs its own deliberate release design.
5. **Migrate confctl as a consumer.** Pin the client and runtime graph in its
   lockfile/Nix package, rerun its focused gen-data oracle/differential cases and
   remove duplicated internal protocol code. The external CLI/file contract
   must remain unchanged. Do not regenerate clients during confctl compilation
   or deployment, and retain a tested old dependency pair for rollback.

Proposed affected repositories: **haveapi**, a **new vpsadmin-rust-client**, then
**confctl** as consumer. Existing **vpsadmin-go-client** is reference material and
need not change. **vpsadmin** needs no server/API change for the initial design;
only a separately approved schema-export fixture or integration test, if the
available sanitized description is insufficient. No configuration deployment,
database migration or fleet-wide update follows merely from adding a client.

Each new crate needs fmt, Clippy, locked compile/unit tests, declared-MSRV and
supported-target checks, license/dependency checks and offline regeneration CI.
Reuse the HaveAPI local Ruby server for wire integration; supplement it with
HTTP faults, interrupted auth, pagination boundaries, role-filtered/partial data
and malicious descriptions. The generated crate needs consumer compile tests;
compiling generated source alone cannot validate auth or response semantics.
Normal committed-deliverable independent review and delegated long checks apply
when that implementation is separately authorized.

Remaining uncertainties: the intended public SDK support breadth and MSRV,
availability/authorization profile of a reproducible full vpsAdmin description,
policy for custom types and partial associations, and exact supported paging/auth
capabilities. These do not block the accepted confctl subset or current M2 work.

Assessment complete. Lead owns any scope decision and user-facing response.
Session remains open: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-17-confctl-rust-rewrite-plan/
