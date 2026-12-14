# Provider feasibility checkpoint

The deterministic provider checkpoint passed on upstream snajpagent `master`
at `a7c2d628845d19399bb57a7c02f04aa3ab2ee38c` and on the earlier plan pin
`1cb45b3babaa068cf8aba507ddd1a8508807423e`. A disposable prototype based on
`a7c2d628845d19399bb57a7c02f04aa3ab2ee38c` proved a scoped Daybreak request through
native `/fallback` against an entitled-account fixture. The lead separately
verified live catalog and a one-word streamed turn on the configured codex-lb
using the exact master fixture binary and its ordinary API-key `/v1` route.
That gateway requires no native transport extension. Direct subscription live
acceptance remains open. [Upstream comparison](https://github.com/snajpa/snajpagent/compare/1cb45b3babaa068cf8aba507ddd1a8508807423e...a7c2d628845d19399bb57a7c02f04aa3ab2ee38c)

## Observed behavior

| Check | Evidence |
| --- | --- |
| Native availability fallback | Two owners used the same saved Codex login. For each, the gateway completed a tool request, the next call returned HTTP 503, and exactly one direct Codex Responses request used the subscription profile. The next tool continuation used the original gateway. The subscription request contained the completed primary tool result, and the next primary request contained the tool result produced during the fallback. Each journal recorded two tool starts, one fallback event and one completed turn. The primary selection survived resume. `/fallback off` survived a second resume. An explicit `/model` switch and restart preserved the selected provider in the same journal. |
| Enrollment, refresh and credential isolation | Each two-owner run made one synthetic CLI device enrollment and one concurrent refresh after expiring the synthetic stored token. The managed file was owner-private and bound to the exact official endpoint. The fixture checked the bearer, account header and route on every call in the cross-provider sequence. The gateway received its own bearer and no subscription account header. A custom-origin OAuth configuration was refused before any request. Journal decoding confirmed the synthetic tokens were absent. `login status` reported expiry without traffic. |
| Ordinary gateway routing | The `/v1` mock accepted `GET /gateway/v1/models` and streamed `POST /gateway/v1/responses`. The Codex-style mock used `/backend-api/codex/models?client_version=0.159.2` for catalog. A hypothetical gateway serving generation only at `/backend-api/codex/responses` rejected the stock API-key `/backend-api/codex/v1/responses`; the disposable opt-in changed only the generation path and retained gateway bearer and generic request shape. This counterexample explains the route seam. The lead's live `/v1` result makes it unnecessary for the configured gateway. |
| Daybreak and entitlement | The prototype fetched the authenticated subscription catalog for the request's account snapshot, matched the selected upstream model and effort, and sent the advertised Daybreak program on the fallback request. The fixture accepted generation only when the expected field was present, and verified its absence on all gateway calls. Missing advertisement, a different model, unsupported effort and an unentitled account stopped before subscription generation. A gateway authorization error sent no subscription request. A simulated subscription rejection produced a terminal error and no retry without the requested option. |

## Native change to carry into implementation

Use the current upstream `master` source as the native base and record its full
revision. The four commits after the plan pin modify active-goal quota recovery,
compaction and the corresponding tests and docs. They leave the provider HTTP
routing, credential handling and catalog decoder used here unchanged. Both
unmodified builds passed the same availability test. The quota changes stay
outside this checkpoint's availability condition.
[Comparison](https://github.com/snajpa/snajpagent/compare/1cb45b3babaa068cf8aba507ddd1a8508807423e...a7c2d628845d19399bb57a7c02f04aa3ab2ee38c)

Keep one managed opt-in on the direct subscription fallback profile. Admission
should require an ordinary availability failure. The prototype used HTTP 502,
503 or 504 for that profile, excluded the existing policy classification and
exercised HTTP 503. Confirm the direct account's advertisement for the exact
model and effort. Add the option before the native request digest is measured
and limit it to the admitted fallback call. Use native turn and fallback state
for return to primary. Keep local readiness, advertised support, submitted
option, server acceptance and independently observed serving treatment distinct.
Catalog advertisement and HTTP success do not establish independently reported
serving treatment. Surface unsupported or rejected settings and preserve the
failure if the service declines the selected option.
[Fallback admission and journal](https://github.com/snajpa/snajpagent/blob/a7c2d628845d19399bb57a7c02f04aa3ab2ee38c/src/app.c#L5247-L5281)
[Model catalog normalization](https://github.com/snajpa/snajpagent/blob/a7c2d628845d19399bb57a7c02f04aa3ab2ee38c/src/provider.c#L1094-L1151)
[Codex request contract](https://github.com/openai/codex/blob/8703d32bd0ea5cf26768859a3dd476df906ba053/codex-rs/codex-api/src/common.rs#L297-L313)

The prototype fetched the catalog immediately with the same credential snapshot
to prove account provenance without relying on the existing endpoint-only model
cache. It added one catalog request per admitted Daybreak fallback. The portal
status and durable effective-state reporting are implementation work. The probe
exercised the fixture accepting or rejecting the submitted option and did not
establish a production response field for effective treatment. Preserve the
same account binding and visible failure contract if implementation uses an
existing explicitly refreshed capability snapshot. Keep the hypothetical
unversioned gateway opt-in out of the selected implementation.
[Current cache lookup](https://github.com/snajpa/snajpagent/blob/a7c2d628845d19399bb57a7c02f04aa3ab2ee38c/src/model_cache.c#L680-L689)

## Reproduction and limits

The source, local patch, harness, binaries and logs are in the private disposable
folder `/tmp/snajpagent-provider-feasibility.R4aKhjYT`. The patch is retained for
review of this checkpoint. No source was installed, committed or published.
No live credentials or provider calls were used in this package. The harness
used empty inherited environment, synthetic OAuth exchanges, a synthetic
bearer file, loopback destinations and temporary state. It exercised an ordinary
availability failure and explicit authorization rejection. The registered
fixture `1639e832-74ac-4f06-8d46-b24073de061c` reached `retired`/`stopped` after
the tests. Temporary per-run owner stores were removed by the harness. No Nix
outputs require a retained GC root for this evidence because the executed local
commands and binaries have finished and the files serve only as receipts.

| Source or build | SHA-256 |
| --- | --- |
| `source.tar.gz` at `1cb45b3babaa068cf8aba507ddd1a8508807423e` | `763652dd5291da4b97f2edac1af3accf3ad7d44e216919b6946e32c98a911884` |
| `master.tar.gz` at `a7c2d628845d19399bb57a7c02f04aa3ab2ee38c` | `b01f5af1683403efc0a8c7bc42a0b5cbe610086eb67f4f21b3352f61e20d8369` |
| `snajpagent-baseline` | `c1acb3a2eaf71da5157752eeec113b2cbb028ebdb7afbfbcaef8ed72b172aefe` |
| `snajpagent-master` | `a414ff61e3aaa2cd103b71c29ed7e0132fd3dbca47fb45a4de0bda8eb719d1a0` |
| `snajpagent-master-prototype` | `dc3c264e5a1702477667c36a7bded75daa24613cf9ca7d27848f63c9eda394ae` |
| `provider-prototype.patch` | `ab9b5169719ed7125feaf75c4fafda5392120f48662a8e3d4f638a5df6f285c7` |

The baseline command was `bash ../build-baseline-vm.sh` in `src/`. The command
`bash ./build-master-batch.sh` from the disposable directory built the unmodified
and prototype master binaries. Both builds exited zero. The scripts use the
locked nixpkgs input `dd3cfcafd3168dacca0c76edcb40f60247041ade` and the repository's
patched libvterm recipe. They build `tests/snajpagent-transport` with `WITH_VM=1`,
`WITH_AV=0`, `WITH_PDF=0`, `WITH_OFFICE_COMMANDS=0`, `-O0` and a fixture-only
`BUILD_VERSION`. `tests/test_store`, built with the same options on the older
pin, decoded journals on both pins. Initial build attempts exposed the archive's
missing Git-derived version and an upstream `WITH_VM=0` undefined reference
(`snag_view_conversation_read`). The VM-enabled build used the published source
without changes. Early harness attempts exposed a prompt-template requirement,
terminal repaint between text fragments and a missing journal reader. The final
harness fixed these and kept all product assertions.

From that disposable directory, the test command was
`env -i PATH=/run/current-system/sw/bin LC_ALL=C.UTF-8 PYTHONPATH="$PWD/src/tests" "$provider_python" probe-provider.py ./snajpagent-$target "$suite"`,
where `provider_python=$(command -v python3)`. Targets were `baseline`, `master`
and `master-prototype` with suites `baseline`, `baseline` and `prototype`
respectively. All three commands exited zero. The logs are
`probe-verified-baseline.log`, `probe-verified-master.log` and
`probe-verified-master-prototype.log`. The fixture served only `127.0.0.1` and
was launched by `dev-session service run`. These are focused transport checks.
The full upstream test suite, release builds, portal integration and rollout
remain outside this checkpoint.

## Live direct subscription acceptance

The account holder must enable device login as appropriate and approve one CLI
device enrollment in the intended managed workspace context. The workspace
operator needs to select the authorized account, model and effort and authorize
a harmless live capability probe. No secret values belong in this evidence.
Use the enrolled client's authenticated catalog to verify advertised access at
the exact selection, then require a harmless Responses request with the option
accepted and capture effective-treatment evidence if the service exposes it.
Keep the injected HTTP 503 and fallback choreography in the local fixture. If
the account, model or effort does not advertise suitable access or the live
request declines it, the Daybreak live checkpoint remains open.
