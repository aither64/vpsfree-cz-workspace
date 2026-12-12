# Generator final review and lead disposition

Reviewer0's final report arrived for the complete range
06865bb847a564fe20e59ea6d72856c2f01a82e3..5ed0022adaced5bfc3c619f977755e4d22077a8b,
tree696a48ee78cc97ece0de436b1a8c836e8f042e31. Saved/native reviewer settings:
gpt-6-astra/xhigh/read_only, native turn01a1419c-ee55-7bb2-836a-92634c4cbce4.
Overall High, all four mandatory lanes, independent static review only.

Blocking: none. Important: G-F1. Advisory: none. No tests were executed by the
reviewer and no source/runtime readiness was certified.

## Important G-F1: response body closed twice on redirect-policy error

General and Risk/compatibility. In clients/go/template/request.go.erb:262–270,
doRaw defers response-body Close before handling the error from client.do.
client.do delegates to http.Client.Do. On a rejecting CheckRedirect, Do returns
a response whose body it has already closed. io.Closer does not require an
idempotent Close. A supported custom HTTP transport can therefore panic or
repeat resource cleanup on the second Close instead of returning the refusal.
This also reaches legacy Call and low-level helpers. It is source-confirmed,
not a runtime-reproduced failure; ordinary net/http bodies usually tolerate it.

Reviewer remedy: handle the Do error, including existing context-error
preference, before acquiring the successful response's deferred Close. Keep
successful body reads/close as now. Add a generated regression with an actual
302 plus Location, rejecting CheckRedirect, counted/non-idempotent body, one
Close and errors.Is on the refusal. Contrast http.ErrUseLastResponse, where Do
returns nil error and an open body that must be read and closed once. Existing
302-without-Location and nil-response transport-error cases do not test this.

Lead accepts G-F1 and the finite remedy. Implementer2 owns the two affected
source/test paths. Root will inspect the exact delta and static checks, fold
it into the unpublished owning generator commit through ordinary hooks, then
run generated integration. This is mandatory-review step9: the requested fix
does not introduce a new public contract/design, so no confirmation-only
reviewer rerun is requested. The original reviewed head/report remains bound
above; later fix checks and head will have additive records.

## Other lane and history conclusions

General otherwise found the shared request/input/raw/typed behavior coherent;
Architecture/repetition and Scope/proportionality found no additional source
finding. Raw interpretation remains consumer-owned, with one transport/body
owner and no generic authentication/discovery framework. Risk/compatibility
otherwise retains context/body lifetimes, same-origin/path/auth ownership,
legacy APIs, no automatic retry and the documented malformed-response errors.
Static Go1.16 compatibility is not minimum-version compilation evidence.

The one sole-parent commit is a coherent capability with implementation,
provider tests and usage docs. No obsolete/fixup/transitional history, repeated
dependency/pin/generated stream or migrations occur in this assigned range.
Representative pinned consumers inspected were vpsadmin-go-client1d9240f,
terraform-provider-vpsadmin29b47dd and vpsf-status5f6db13; they are not upgraded
or runtime-certified by this review. Independent five-path disk/index/blob
binding and complete32019B diff SHA256
7abc50710824a00d0ee5c4148754411b06b46661fe421c83eba6c199f7bb03bb matched.

The initial access mismatch, omitted default GEM_PATH/rexml setup failure,
checkout trust refusal, metadata capture guard failure, actual hook warnings
and receipt limitations remain separate historical facts. The reviewer matched
the nominated27 receipt files, not every session artifact. Captured OPTIONS is
public schema metadata, not authentication or state-mutation evidence.

Remaining: G-F1 remediation, actual generated integration/regeneration and
client compile/drift checks; explicit generated-code license grant; public
module resolution; core adoption/final review and native/package/configuration/
installed acceptance. The client licensing question remains unanswered.
