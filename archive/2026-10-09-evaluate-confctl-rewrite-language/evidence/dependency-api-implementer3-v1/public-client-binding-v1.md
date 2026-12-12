# Public client binding addendum — static, source held

Message ID `293d0b61-b9e5-43f4-91ce-ba776836d014`. The earlier actual-generated-static-v1 assessment
is now bound to public `github.com/vpsfreecz/vpsadmin-go-client`
`v0.0.0-20261016074816-30686062fc4a`, commit `30686062fc4ae013dc93b8ec6cc1562ee6c368ac`. The public
module receipt, sums and approved MIT license hash are in the JSON sidecar.
Root's all682 public-hash comparison is reused; this task did not repeat that
census. All14 generated files selected by the earlier consumed-action assessment
are hash/length-identical in this public module, so its eight-action signature,
setter, route, namespace, raw/context and query evidence remains applicable.
The seven added Custom-input actions are not consumed here; the public
`types.go` has the separately reviewed locale KeepAlive line.

All14 frozen API postimages match the assembly worktree. No source/index/ref,
workflow, manifest/Nix/notice or original author WIP was changed or staged.
No required contract/symbol/type/route correction was identified. No concrete
compile mismatch is established; actual compilation is still pending.

## Generated error boundary

CallRaw returns validation, request construction/URL/marshal, HTTP client and
body-read errors; it does not classify complete HTTP/API failures or decode
typed output. The adapter returns `API request failed` for those SDK errors
without formatting or wrapping the original error. This deliberately groups
validation/transport/body failures rather than guessing their phase from error
text. URLs, localized validation details, credential/challenge values and body
reader errors therefore cannot flow through that SDK-error diagnostic path.
When the request context is canceled or its budget expires, the exact
`requestCtx.Err()` sentinel is returned instead. Authentication adds its local
wrapper with Unwrap, preserving context identity for errors.Is.

Complete raw responses retain distinct safe categories: redirect refused, access
forbidden, HTTP request failed, API action failed, invalid JSON, malformed
envelope and missing/malformed response payload/namespace. API message/errors
stay in private invocation memory; apiFailure.Error returns only its fixed kind.
Prompt failures are also redacted locally; no upstream SDK error is passed
through AuthenticationError unfiltered. The adapter does not invoke generated
ValidationError.Error or typed decoding. No new error layer or compatibility
change is needed for the published contract. The sidecar records each branch.

This is source reasoning, not an executed redaction/context test. Existing owning
redaction/cancellation and file/order fixtures still need root's first actual
client compile and focused execution after imp4 freezes the final manifests.
Retain known auth/expiry/no replay, raw/null/exact-number associations and partial
file-effect obligations, ordinary hooks and committed consumer review before
long acceptance. No compilation/tests/vet/hooks/commit/ref/network or local
replace occurred. The accepted client review/license does not accept the
unverified consumer. Source remains held for root.

https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
