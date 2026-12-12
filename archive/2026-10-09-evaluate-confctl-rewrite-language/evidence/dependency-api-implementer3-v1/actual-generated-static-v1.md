# Actual generated-client comparison: source held

Message ID `d8eb948e-f724-408b-89d6-efa2999e49c3`. Static comparison of the frozen14-path candidate
against the actual682-file generated candidate from corrected generator3883cd82
found **no required adapter symbol, type, route or namespace correction**.
All14 source files still match their original freeze bytes. No source, stage,
ref, module or generated file was changed.

The eight consumed actions expose exactly
`CallRaw(context.Context) (*client.RawResponse, error)`. RawResponse has
`StatusCode int` and `Body json.RawMessage`. Generated token Request/Totp/
ResetPassword setters match every used name and string/int64 type; selected
fields omit scope and serialize an empty `_meta` object as the fixtures expect.
The generated read paths and parameter names are exactly v7.0/vpses(vps_id),
nodes(node_id), locations(location_id), environments(environment_id), and one
unfiltered networks Index. Included metadata uses `_meta[includes]` with no
extra selected query fields. String path setters use url.PathEscape, matching
the revised fixture and preserving numeric ID text without int64 narrowing.

Shared request source uses NewRequestWithContext for GET/body dispatch and
reads/closes the acquired body before returning its untouched bytes. This fits
the adapter's direct timeout context and finite raw decoder; no typed output
roundtrip or context workaround is needed. New, SetHTTPClient,
NewAuthTokenResourceToken and SetExistingTokenAuth retain the consumed shape.
Auth actions use fresh clients without Authentication; resource calls install
the completed token only. No descriptor/auth engine needs to return.

The JSON sidecar binds exact selected generated-source hashes and the action
matrix. This is not compilation, runtime or final adoption acceptance. Root's
generated compile/drift investigation, actual public version and licensing remain
pending; owning adapter/core tests and error-category checks remain pending that
real dependency handoff. No fake client/pin/replace/test workaround was used.

Read limits: initial tracking-relative cats from repo CWD missed those evidence
paths; direct tracking reads succeeded. One exec launch failed before child
creation (ENOENT); no native status/streams are inferred for it. The distinct
tracking-CWD static comparison succeeded. These did not alter frozen source.

https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
