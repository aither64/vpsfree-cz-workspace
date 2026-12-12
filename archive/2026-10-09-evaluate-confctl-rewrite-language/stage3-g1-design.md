# G1: private gen-data projections and fixed-file writes

Design proposal for lead acceptance, 2026-10-12. This refines the accepted
[Stage 3 G1/G2 contract](stage3-design.md#gen-data-reusable-projection-separate-authversion-gates).
It selects no application authoring, private preparation, review, checks or
capture. The only document authored by this assignment is this file;
`design.md` and `stage3-design.md` remain held. Lead owns their later authoritative
pointer reconciliation before substantive application work.

G1 provides typed, independently testable projections and the existing two
file workflows. It exposes no core command adapter, CLI availability, API/auth
provider, network connection or new SDK service. All three gen-data leaves stay
unavailable until G2's complete auth/version/expiry/protected-prompt gates and
their integration close. I2 containment/real optional commit remains blocked;
G1 has no dependency on a replacement containment mechanism.

## Source owners and evidence boundary

The oracle is confctl `cc40679d267165aecfa569128438bb55fe910268`, read from
`/nix/store/687gh0mm2wkglzjadgchdnymam67jm9a-source`. Current Go head is
`e544c3dfef54fe2b58f434912b3181b4201f46a5`; the two Go owner bytes also match
`/nix/store/91d63v3xas3cqqw1mr9shr0rm9df15sg-10wgv2q8s2511qib7xn6ixmbj951zj3n-source`.
HaveAPI files below are the installed pinned haveapi-client 0.29.8 under
`/nix/store/bynmn4awmv94frj6q2mphvmxggdpwih2-confctl-deps/lib/ruby/gems/3.4.0/gems/haveapi-client-0.29.8/lib/haveapi/client`.
These are source nominations; no new loaded-feature, compiled-image or runtime
equivalence proof follows.

| Owner | Consumed source and SHA256 |
| --- | --- |
| Ruby `lib/confctl/cli/gen_data.rb` | Entire file; all 7–10, containers 12–46, network 48–66, client 70–92, files 103–112. `6839adcd3aaeab7174a0d5fd59576546a5a7a8ace9612b797e9aaff320d8c087` |
| Ruby `lib/confctl/nix_format.rb` | Entire file; scalar dispatch 42–85, map 87–110, array 112–122. `27fa7aced19c96a652afc080d00c8d284e2bdb176f7f99b0d4891fe0763fca52` |
| Ruby `lib/confctl/machine.rb` | Metadata and dotted lookup; `59a774a077d2545b2bfa508e5effdc854196e74dae8085c13bd77d1a0982220e` |
| Ruby `lib/confctl/machine_list.rb` | Inventory iteration without managed/runnable filtering; `25c6eb0f47ede17ee0dd6b0c326d77b21db0375b0f9595a0a7aeca9e852b779e` |
| HaveAPI `resource.rb` | Action failure and object/list wrapping; `6e8ca9c8215c66e0bee3ec6f8bf357b59c935ede0628bb32de08b6d5a296d0bd` |
| HaveAPI `resource_instance.rb` | Resolve, scalar getters and association construction; `d7abe9d508a59123f793c00399d97619f9f8ee63aa49d2e10c4fff2eda5fe529` |
| HaveAPI `resource_instance_list.rb` | One returned list, no automatic pagination; `908edd5b97e4a22edfb9540ed2398bff497e987db312aeed037f5cb750b4866f` |
| HaveAPI `response.rb` | Namespaced payload versus metadata/status; `0978e8173978bcfd386c98bd7ebb0b7955e0699bbee9071c07eb10ba7e560c0a` |
| Go `internal/core/model.go` | Machine.Attributes and ordered DecodeMachines, preserving json.Number; `4bdf343248ef902716aadd3e143155ace0d4eab3a0e033da4d469cf0d3204f01` |
| Go `internal/core/extension.go` | NixLiteral/nixFormat 399–453, reused formatter owner; `4b5aae8570fd199c0d15d9062064ae60eb7f9daf5c067da6f621b024aa049cac` |

The [formatter disposition](evidence/stage3-g1-nix-layout-design-disposition-v1.json)
was read completely; its actual SHA256 is
`3b7fe6f6fd42c29798727399456c830fde3798b9ce57def33630ae068e12e92a`.
The extraneous hash in the earlier sent message is disregarded; it was not a
measured nomination. This receipt permits the private formatter-owner delta below.
Current ordinary layout is source-derived, not newly observed.

Implementer2's exclusive inventory under
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-g1-source-inventory-v1`
has not been accessed. No completed report has yet been delivered to this
design owner. Its consumed type/state/fixture findings must be integrated after
lead delivery; they are not assumed completed here. The narrow nullable
string/integer model below is a proposal for normal described fields, with
malformed/wider scalar domains explicitly pending that inventory and later
original characterization.

## Minimal owners and interfaces

Prospective application files are
`internal/gendata/generate.go`, `files.go`, `generate_test.go`, `files_test.go`,
plus the bounded formatter span in `internal/core/extension.go` and a new
`internal/core/gendata_format_test.go`. No other core/process/CLI/SDK owner is
needed. The old Stage 3 destination `internal/core/gendata.go` remains a later
G2/integration owner; do not create it to advertise a partial leaf.

Use a private-package `Field[T]` with `Present bool` and `Value *T`: absent is
false/nil, explicit null true/nil, and a value true/non-nil. This preserves
absence for a future provider without inventing zero-valued observations.
A false Present with non-nil Value is invalid construction. Only the following
consumed fields belong in the DTOs:

- `MachineInput`: diagnostic inventory name, `Container Field[ContainerRef]`,
  and `HostName`, `HostLocation`, `HostDomain Field[string]`.
  `ContainerRef.ID` is `Field[json.Number]` for exact integral ID tokens.
  No Managed, Runnable, Carrier, Target or selector field is required.
- `VPS`: `Node Field[Node]`; `Node`: `ID Field[json.Number]`,
  `Name` and `DomainName Field[string]`, `Location Field[Location]`;
  `Location`: `Domain Field[string]`, `Environment Field[Environment]`;
  `Environment`: `Domain Field[string]`.
- `Network`: `IPVersion Field[any]`, `Address Field[string]`,
  `Prefix Field[json.Number]`. Only IPVersion uses a finite primitive slot:
  preserve the actual decoded string, bool, integral json.Number or float64,
  with absence/null represented by Field. Do not replace the original value
  with only a family/unmatched tag. G2 owns decoding and supplies canonical
  integral number tokens versus floating values; G1 adds no JSON parser.
  Numeric 4/6 and floating 4.0/6.0 match their families; string "4", bool and
  null do not. Keep their primitive identities in fixtures and helper inputs,
  even though IPVersion itself is not emitted. Do not coerce to zero or reject
  an otherwise readable row merely because its version is nonnumeric.
  Preserve exact integral prefix/ID tokens without machine-int truncation.
  Non-scalar/malformed responses and the wider float/encoding domain remain
  pending the delivered inventory and source/capture gates; the primitive slot
  is not a generic parser, recursive value model or serializer.

Use ordered slices for machines and network results. A typed `Source` has only
`ShowVPS(context.Context, Field[json.Number]) (VPS, error)` and
`ListNetworks(context.Context) ([]Network, error)`. Keeping the nullable ID
at this seam avoids inventing ID 0 or prevalidating every later row. Test doubles
are local Go values/callbacks, not HTTP or generated-client substitutes.

A `Generator` contains configuration `Root`, this `Source`, and
`Literal func(any) (string, error)`. Its finite entrypoints are
`Containers(ctx, []MachineInput) error`, `Network(ctx) error`, and
`All(ctx, []MachineInput) error`. Pure row/map helpers in `generate.go` build
only `map[string]any`, `[]any`, string, nil and exact numeric scalar values
accepted by the injected formatter. Those helpers neither open files nor call
the source. The Containers workflow obtains each VPS and immediately applies
the same pure row helper before requesting the next VPS; do not fetch all VPSes
first and then discover an earlier projection failure.

The later core adapter maps raw `Machine.Attributes` with explicit presence
checks. Do not use `Machine.Attr` for container objects: it applies presentation
conversion, collapses missing/null and may produce private Ruby-inspection text.
Use all ordered machines, never `Select`, Managed or runnable filtering. No
adapter is authored in this unit. Existing core Machine and inventory behavior
stay unchanged.

G2 owns decoding, described field availability, authentication, API errors and
the exact node → location → environment association-resolution sequence.
`ShowVPS` means the consumed association chain has been resolved or returned
its specific error, without cross-entry caching. It must honor
`_meta.resolved/path_params`, includes `node__location__environment`, and
described show routes. Absence/null of a scalar maps to nil at the projection;
absence/null of a dereferenced association is an error, not a blank Node.
Unresolved associations cannot be disguised as empty DTOs. Provider failure
returns immediately; no retries or error-to-empty-list conversion.

Preserve the original per-entry access/error order when implementing G2:
node.id, node.name, location.domain, environment.domain, then node.domain_name
and environment.domain for fqdn. Missing described getters, failed association
resolution and malformed types need original-backed presentation before public
integration. The G1 DTOs do not certify that eager validation of an entire API
response has the same error timing. Do not preflight network fields in All
before the containers file is replaced. G1 adds no authentication operation:
later G2 authenticates once before inventory/access and shares its one
invocation client across both calls.

## Projection and ordering invariants

Containers skips only absent/null container metadata. An empty container object
is not a skip; it reaches the nullable-ID source seam. A non-null false/string/
array container from malformed metadata is not silently treated as absent:
the later adapter must report its typed conversion failure, with exact original
exception behavior still uncharacterized. This is not a new public input
restriction or a claim to all-input compatibility.

For each included entry, call ShowVPS exactly once, sequentially, including
repeated IDs and duplicate names. Form the key from host.name, host.location,
host.domain, dropping only absent/null components and joining the retained
strings with ".". Empty strings stay: all null gives "", three empties gives
"..". Do not substitute Machine.Name, host.fqdn, target or an API hostname.

The value is exactly `{ node = { id; name; location; domain; fqdn; }; }`:
id/name from Node; location from Location.Domain; domain from
Environment.Domain; fqdn is Node.DomainName + "." + Environment.Domain,
with a null/absent string contributing "" in this interpolation only.
Other missing/null scalar values serialize as null, not "" or 0.

Assign each successfully projected value in encounter order. The last
successful duplicate FQDN replaces the whole prior value; a later failed
duplicate aborts before the file is opened and does not save the earlier map.
Do not deduplicate requests, merge Node fields or sort input before projection.
Map output is sorted by the shared formatter only after all rows succeed.

Network makes one unfiltered ListNetworks call. Retain only numeric version
4 and 6 in separate arrays under literal keys ipv4 and ipv6. Iterate in source
order within each family; preserve duplicate entries. Other numeric versions,
absent/null version and empty lists contribute no entries. Every selected item
has exactly address and prefix, with scalar absent/null retained as null.
No CIDR parsing, canonicalization, validation, sorting, inferred filtering,
pagination or deduplication belongs in G1. Missing described getters and invalid
envelopes remain G2 errors; a present nonnumeric version is simply unmatched,
not a fabricated zero. Do not validate address/prefix of unselected rows.

## One formatter, two private key-layout policies

Current NixLiteral always quotes map keys; Ruby's normal generated-file layout
does not. Lead selected a bounded per-call mode in the existing core owner,
preserving all current default consumers. Add unexported
`genDataNixLiteral(any) (string, error)` and an unexported key-layout parameter
through the existing recursion. The public/internal-consumer `NixLiteral`
entry selects always-quoted behavior exactly as before. Only the future core
gen-data adapter selects the new entry and injects it into G1.

For each map in the new mode, use bare keys only if every complete key matches
the ordinary ASCII policy `[a-zA-Z_][a-zA-Z_\-']*`: there are NO DIGITS in the
tail. Otherwise quote every key of that map. Each nested map decides
independently. Thus ipv4/ipv6 are quoted at the network root, while
address/prefix/node/id/name/location/domain/fqdn are bare within normal maps.
A digit, dot, empty key or other unsafe character causes quote-all for that
map; empty maps keep their existing two-line form. Match the complete ordinary
ASCII key, not Ruby's broader line-anchor/encoding quirks.

Reuse one traversal, lexical key sorting, two-space indentation, array order,
scalar formatting and escaping. Quoted keys still pass through the existing
safe string encoder, including interpolation escaping. No global mode,
serializer copy, output rewriting/regex stripping, raw expression interface,
SDK schema change or new public option. Existing `format.nix` service dispatch
at extension.go:220 must still call NixLiteral and retain always-quoted mode;
recursive calls carry only their entry's selected mode. Inventory all callers
before source editing.

The intended delta is restricted to the existing formatter span at 399–453:
entry selection, private mode/ordinary-key predicate, mode propagation and
map-key emission. All other extension.go bytes and the default output corpus
must remain exact. A source inverse restores the old entire formatter span
against SHA256 `4b5aae8570fd199c0d15d9062064ae60eb7f9daf5c067da6f621b024aa049cac`
and removes only the new G1/test files; no mechanical extraction is needed.

Safe escaping of unsafe strings/keys is the accepted correction, not original
byte equivalence. Existing scalar encoding is unchanged: broad Ruby dump versus
Go Quote/Unicode/control behavior, floating formatting and arbitrary malformed
values are not closed by this key-layout decision. G1's normal integer/string/
null cases require separate original bytes. Any additional concrete mismatch
needed by the consumed field inventory returns to lead before widening the
formatter; do not fix numbers/strings opportunistically or normalize files.

## Fixed-file side effects and recovery

Files are rooted at the supplied configuration directory, with just these
private fixed relative names:

- `data/vpsadmin/containers.nix`
- `data/vpsadmin/networks/containers.nix`

Callers cannot supply another relative filename. For each leaf, complete source
calls and projection first. Open its fixed sibling `NAME.new` with create,
write-only and truncate (requested mode 0666, inherited umask; an existing
regular .new keeps its mode). Only after successful open invoke Literal once,
write the complete result plus one final LF, then close once. Rename .new to
NAME only after serialization, write and close succeed. Current formatter
returns no trailing newline; no trimming or generic puts emulation is needed
outside this fixed formatter contract.

Open failure must precede serializer evaluation. A serializer failure leaves
the opened/truncated .new; a write failure can leave partial .new; a close or
rename failure leaves the actual resulting sibling in place. Attempt close
after render/write failure without replacing the primary error; a sole close
error prevents rename. Errors wrap their underlying cause with fixed path/phase
for callers; no invented Ruby message matching or errno equivalence.

Use ordinary os.OpenFile/os.Rename and a small unexported write-and-close helper
if needed to exercise deterministic write/close failures through io.WriteCloser.
That helper is not a filesystem framework. No mkdir, fsync, random temp,
exclusive-create replacement, automatic unlink, rollback, retries, locking,
mode repair or new symlink policy. Ordinary path/symlink semantics are retained;
this is not hostile-directory containment. Do not claim atomic durability or
an all-files transaction. Parent directories must already exist.

All calls Containers then Network with the same Source. Any containers error
prevents ListNetworks entirely. Once containers replacement succeeds, a later
list/projection/open/write/close/rename error leaves that completed file and
the actual network target/.new state. Never fetch networks early, roll the
first file back, or pre-render both files. Recovery is inspection and deliberate
restoration/re-execution by a separately authorized caller; G1 takes no recovery
action itself. Sequential Ruby/Go consumers retain filenames and Nix values;
concurrent writers gain no new coordination.

## Focused actual-code verification plan

Tests are prospective and source-derived unless a later exact oracle capture is
cited. Keep synthetic expected literals in tests; never copy candidate output
into an original reference or label a model fixture as an observed Ruby result.

1. Exercise real pure row/map helpers and Generator with a recording Source:
   absent/null versus empty container, nullable ID forwarding, unmanaged/carried
   entries represented without filters, repeated IDs, duplicate FQDN last wins,
   null and empty host components, every node field, null scalar versus each
   missing association, first/second ShowVPS failure and no further calls.
   Assert full projected objects, call order, no premature file open and unchanged
   input DTOs. Do not test only a recreated formula.
2. Network source called once, mixed ordered 6/4/other/null values, 4.0/6.0
   numeric equality, ignored string/bool versions, repeated rows, empty arrays
   and null address/prefix. Assert actual primitive type and presence survive
   in fixture/helper inputs: integer versus float, string "4" versus number 4,
   false versus null versus absent. Do not reconstruct them from a family tag.
   Unselected rows must not cause address/prefix errors.
   Assert complete ipv4/ipv6 arrays and every scalar, not just counts.
   Invalid typed-construction/description cases must not silently become zero.
3. In core/gendata_format_test.go use the actual private formatter and actual
   Generator on disposable files. Check exact normal nested containers/network
   bytes, indentation, final LF, empty map/list, sorted map keys and preserved
   array order. Cover per-map all-bare/all-quoted/mixed, "_" and apostrophe/
   hyphen keys, digits at first and later positions, dot/empty/unsafe keys,
   quote/backslash/interpolation escaping and nested independent decisions.
   Expected normal strings are independent source predictions until captured.
4. Assert byte-identical old NixLiteral output for the same maps (all keys
   quoted), scalar/array/error cases, and retained extension dispatch/site
   consumers. Run existing TestNixEscapesInterpolation and extension/core
   regressions. The new mode must not be reachable through SDK/RPC flags.
5. Disposable filesystem tests cover creation, replacement, mode retention of
   existing .new, missing first/second parent with no mkdir, stale .new truncation,
   open failure before Literal, render error after open, actual rename collision,
   retained .new and exact partial All behavior. A scripted io.WriteCloser
   exercises short write/error/close-once/primary-error precedence in the actual
   helper; it is synthetic failure evidence, not a kernel permission claim.
   Permission/symlink details needing genuine original behavior stay separate.
6. All success uses one source, completes containers replacement before the
   network callback, and leaves the first file after each selected second-stage
   failure. Rejected operations do not create additional directories/files.
   No test authenticates, launches a process, invokes Nix/HTTP or writes a
   repository fixture/Expected directory.

Implementer2's completed type/state-fixture inventory is a prerequisite to
final source assignment for the nullable numeric/string domains, malformed
inputs and any existing original-backed samples. Integrate delivered findings
here without guessing from its active paths. No arbitrary test-count target
or new test/observation framework is required.

## Later original characterization and integration gates

The existing catalogue nominates gen-data.containers/network/all/auth/
serialization families, not accepted full gen-data observations. The installed
116, private M01–M10 and additional15 acceptances stay closed; they supply no new
G1 original output. The existing hook-only oracle driver handles rediscover and
deploy hooks, not gen-data; the ordinary fixture dispatcher replaces tools, not
the in-process VpsFree client. Do not claim unchanged compat --observe alone can
fake this API.

The smallest later G1 original route is a separately selected offline adapter
exercise of the immutable GenData projection/file methods with finite injected
machine/client responses. It must bind the exact cc40679 methods/NixFormat,
Ruby3.4.9, pinned gem owners and disposable root, record its injection boundary,
and keep credentials/auth/HTTP bypass explicit. Finite ordinary cases cover
empty and populated containers/network, duplicate keys and ordered requests,
null scalar/association failure, missing parents, leftover .new, serializer
failure and All's first-file-survives-second-failure state. Capture exact file
bytes/modes and errors; no native runtime/String/filesystem exception behavior
is inferred from source. A later design must show how it calls those actual
methods without changing their bodies; no adapter is authored or selected here.

G2's separate local described-API fixtures must then cover real client
association resolution/null/errors, auth challenges/expiry/version routes and
protected prompts before a complete CLI integration. No production API
description, credentials, provider dependency or generated code is introduced
by G1. Once the real CLI boundary exists, use the existing ordinary installed
harness and owned deadlines/cleanup with independently accepted original and
candidate records. Any required fixture adapter is a finite future disposition,
not permission for a new recorder/protocol now.

Keep Load/Normalize/Equal unchanged. Cross-side exclusions remain exactly
ConfigRoot, RunRoot, SourceRevision, Executable and ExecutableSHA256. FixtureSHA,
ordinary file/log whitespace, state modes, events, argv and StdinMode remain
observable. No expected/reference generation from Go, aliasing, file-content
normalizer, generalized TEMP comparator or self-comparison. Source-derived
layout and safe-escaping corrections must stay distinct from original-backed
normal bytes and selected candidate correspondence.

## Quick, commit, review and longer gates

After lead accepts this brief and assigns source work, nominate the exact base,
new files and private formatter span before editing. Protect every existing
source/config/SDK/site/registry/help/input owner outside that span, dependency
pins, harness/normalizers and accepted packets/evidence. This assignment grants
no old dictionary or held-document guard supersession.

From the confctl worktree, use the declared cached experimental Go1.26.5
environment. Prospective quick commands are
`go test ./internal/gendata ./internal/core -run 'TestGenData|TestGendata|TestNixEscapesInterpolation' -count=1`,
`go test ./internal/gendata ./internal/core ./internal/cli` and
`go vet ./internal/gendata ./internal/core ./internal/cli`.
Resolve the actual new test names in the source assignment; do not report a
passing regex that selected no tests. Use
`nix develop --offline --no-write-lock-file .#experimental --command env GOTOOLCHAIN=local GOPROXY=off GOSUMDB=off`
with the selected command and exclusive GOCACHE/GOTMPDIR, fixed declared locale,
existing module cache, no credentials and no toolchain download. Exact native
argv/env/CWD and actual results belong in later verification records. No command
above has been executed by this design task.

Keep one functional G1 commit with projection/files, owning formatter mode and
meaningful tests unless lead selects another coherent boundary. The reason for
bundling is that ordinary generated-file layout and its default-consumer
protection are part of the same private unit. Use repository Overcommit hooks
(RuboCop/Nixfmt plus effective inherited hooks), a file-backed commit message,
no bypass, and no unrelated generated/pin changes. Quick checks and intended
commit precede independent mandatory FINAL review; lead selects the eligible
review-purpose member's current saved settings. General, architecture,
scope/proportionality and risk/compatibility apply to this file/format boundary.
No reviewer is assigned here. Review explicitly checks no migrations, preserved
default formatter consumers, sequential effects and absent public availability.

Only after affected final review, select broader root test/vet/race, separate
compat-module regressions and normal Ruby checks through a fresh mandated
watcher for uncertain duration. Longer original adapter captures, safe-literal
Nix evaluation, actual package/ELF/source acceptance and G2 installed comparisons
are separate selected operations. Stop and preserve failures, with no automatic
retry or expanded execution authority. No package or performance result is
implied by these recipes.

G1 changes no database/state schema, public API/wire format, SDK surface,
production configuration/pins or normal Ruby default. New files use the existing
Nix schema and filenames; ordinary output layout is preserved through the
approved private mode. Restoring the prior binary and deliberately inspecting
the two targets/.new siblings is the recovery boundary; no deployment or
migration is selected. S1a, existing inputs and all prior finite acceptance
remain unchanged. Real Nix/Git/editor/index/hooks/ctty/job-control/inherited
signals/cancellation and I2 remain unaccepted as previously recorded.

This proposal needs lead acceptance, the delivered inventory reconciliation,
and separate implementation/verification assignments. It supplies no gen-data
availability, default replacement, merge, deployment or readiness claim.
Session remains open. Portal registration remains held after the recorded
unfinished-creation refusal; no start/repair or manual bypass is authorized.
The [stable session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/)
is unchanged.
