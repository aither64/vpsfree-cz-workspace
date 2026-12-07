# Package A: shared worker provider operation and target discovery

Owner: implementer0. Design: [design.md](design.md), package A. Application
implementation is confined to the session's `codex-web` worktree. Lead writing
pass completed before commit; its README/reference/error wording is retained.

## Revision and publication

- Repository: `git@github.com:aither64/codex-web.git`.
- Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-02-codex-provider-fallback/codex-web`.
- Feature ref: `refs/heads/2026-12-02-codex-provider-fallback`.
- Base: `3360e1bc6b8a56f1fcb5b235c4498dde6bad863c`.
- Committed head: `e1c19b879fc8e01a6794feebe7b0f6197f6c4dbd`.
- Tree: `03ebc38ed844b9fadb0b8a8ef6593ecca26aa978`.
- Fresh `git fetch origin` retained that exact base at `origin/master` before
  commit and publication. `git push --set-upstream origin
  HEAD:refs/heads/2026-12-02-codex-provider-fallback` completed, and fresh
  `git ls-remote --heads origin refs/heads/2026-12-02-codex-provider-fallback`
  returned the exact head above. The feature ref is published, not integrated.
- Working tree was clean after commit. No declared hook framework or active
  hooks exist in this repository; none was bypassed.

Complete base-to-head history is one logical commit,
`conversation: expose worker provider selection and target catalogs`. There are
no superseded implementation commits, downstream pin updates or migrations.
No persisted CW format or native Codex package was changed. Independent final
review and cross-repository pinning remain lead-owned; no integration or
deployment was requested or performed.

## Delivered contract and files

| Files | Deliverable |
| --- | --- |
| `conversation/backend/worker_provider.go`, `conversation/backend/operations.go` | Optional neutral `WorkerProviderClient`, confirmed selection, immutable requested change, operation result and bounded public error dispositions |
| `conversation/worker_provider.go`, `conversation/handler.go` | Capability-based read, target catalog preview, change admission and result routes; strict IDs/revision/selection validation and explicit unsupported behavior |
| `conversation/legacy.go`, `conversation/backend_codex.go` | Legacy `Target.WorkerProvider` forwarding without extending the existing `Client` interface |
| `conversation/assets/conversation.js` | Shared browser methods preserving opaque conversation identity, stable operation body and request cancellation |
| `codex/client.go` | `ListModelsWithOptions` for a trusted provider and hidden entries with unchanged selection through pagination; ordinary `ListModels` keeps default picker behavior |
| `codex/model_catalog_test.go`, `conversation/worker_provider_test.go` | Scoped pagination/exact target and effort checks; shared neutral/legacy consumer, support/authorization, stale/dedup/conflict, requested/applied, malformed/unknown inputs and safe error tests |
| `test/conversation_browser_contract_test.cjs`, `test/codex_protocol_contract.py` | Browser wire/cancellation coverage and exact provider/hidden native request variants plus declared-property checks |
| `README.md`, `docs/reference.md` | Entry point, shared adapter/consumer contract and exact target discovery reference |

`Capabilities.WorkerProvider` grants the optional group. Nil support returns 501
`worker_provider_unsupported`; it never routes to another backend. Routes below
the opaque worker are `GET/POST worker-provider`,
`GET worker-provider/models?providerId=ID`, and
`GET worker-provider/operation?operationId=UUID`.

The adapter authorizes the current worker before lookup and reconciles an
unchanged operation before fresh CAS. Changed intent conflicts. Opaque revision
must cover original worker incarnation, binding/selection, authoritative source
model/effort and inheritance defaults. Optional provider/model/effort use pointer
fields; omission preserves settings, empty/null values reject. Completed results
require a confirmed applied selection; failure does not promise rollback. Native
paths/IDs, endpoints and credential references are outside the public contract.

`WorkerProviderModels` is an ordinary target-provider picker read; DW can reuse
its catalog owner. Trusted fallback validation explicitly sets
`ModelListOptions{ModelProvider: ..., IncludeHidden: true}` and reuses the existing
`ResolveForkThreadSettings` exact unique model/effort check. No duplicate validator
or provider framework was added. Source effort remains authoritative even when
the target default differs. Live model entitlement is not established by metadata.

Concrete types/paths and these adapter obligations were sent directly to B,
D and architect0 with confirmed receipts
`e9c9b4f1-37dc-4d86-b7d7-054557a79c28`,
`e0724d18-76ea-4f20-b54a-c405eb2fd5e8` and
`47cf6a24-6fc5-4fde-a38d-5e5e90ec56cb`.

## Checks and exact native provenance

Commands run from the worktree using its Nix environment:

| Command | Result |
| --- | --- |
| `nix develop --command gofmt -w` on changed Go files | Passed; formatting committed |
| `nix develop --command go test -mod=readonly ./conversation ./codex -run 'TestWorkerProvider\|TestScopedHiddenModelCatalog' -count=1` | Passed after final handler/prose changes: conversation 0.025s, codex 0.048s |
| `nix develop --command node --check conversation/assets/conversation.js` | Passed |
| `nix develop --command node --test test/conversation_browser_contract_test.cjs` | Passed, one suite, 1.94s |
| `nix develop --command python3 test/codex_protocol_contract.py --coverage-only codex/client.go` | Passed after corpus correction below |
| `nix develop --command python3 test/codex_protocol_contract.py /tmp/cw-provider-fallback-schema-x_nlwoxl/schema codex/client.go` | Passed: `Codex App Server protocol contract is compatible` |
| `git diff --check` | Passed before commit |

The exact selected executable
`/nix/store/33v3lpaqnandzm1y5b649w3f3y4anknr-codex-package-0.172.0/bin/codex`
reported `codex-cli 0.172.0` and generated the corpus input with
`app-server generate-json-schema --experimental --out /tmp/cw-provider-fallback-schema-x_nlwoxl/schema`.
A separate disposable `CODEX_HOME` was used beneath that temporary directory;
no model, settings or App Server request was made. Codex warned that helper
aliases cannot be materialized beneath `/tmp`, then completed static schema
generation successfully.

Generated `ClientRequest.json` SHA-256:
`4128a81cf06664c486ac99ae2d9f25a126f2b0319edd91b049fe80a87c4737e2`.
Generated `v2/ModelListParams.json` SHA-256:
`3f48937b1e0348ede28d539011c571909fd79cb9f05d2343fe484839633cfdf7`.
Native source evidence remains
`/nix/store/06gr2x0sp5fzjjybbwkf6ngd72ssbszg-source`; generated experimental
schemas from the selected executable are the actual full-corpus input.

Two failed checks were diagnosed without changing product requirements:

1. Adding option variants to the one-per-call-site corpus inflated its coverage
   counter. They now validate separately as variants of the same call site;
   both coverage and full schema validation passed afterward.
2. The checked-in native source schema lacks the existing experimental
   `project/create` request. The selected executable's `--experimental` schema
   includes it and validates the complete corpus. No unrelated contract was edited.

## Full package check, publication and remaining dependency

Lead registered monitor operation `a6812b0d51754fcc8d87d8f646c3f6b8` for:
`["nix", "develop", "--command", "go", "test", "-mod=readonly", "./..."]`
at the above clean head/tree. It finished exit 1 in 31.715 seconds; watcher
reported all command sessions joined (81211). Full log:
`/tmp/cw-provider-fallback-A-e1c19b8-go-suite.log`. The example and conversation
packages passed; codex had exactly one failed test,
`TestQueueDeletionResponseLossReconcilesAfterClientRestart`, before its socket
fixture could bind. Other tests continued normally; no unchanged full-suite
rerun was performed.

The log's path was exactly 108 bytes:
`/tmp/nix-shell.2aP1q4/TestQueueDeletionResponseLossReconcilesAfterClientRestart156186947/001/app-server.sock`.
Linux pathname sockets allow 107 bytes plus the terminator. Python's AF_UNIX
bind of that same path reported `AF_UNIX path too long`. The existing test at
`codex/client_test.go:2777` uses `t.TempDir()` directly, so Nix's shell temporary
prefix caused the overflow. The common socket fixture at `:4743` already uses
a short explicit `/tmp` directory. No source fix or verification subsystem was
needed.

The only rerun was the known quick failing test at the unchanged head:
`nix develop --command env TMPDIR=/tmp go test -mod=readonly ./codex -run
'^TestQueueDeletionResponseLossReconcilesAfterClientRestart$' -count=1`.
It passed in 0.038 seconds, exit 0. Log:
`/tmp/cw-provider-fallback-A-e1c19b8-queue-shorttmp.log`.
This focused result resolves the diagnosed environment failure alongside the
unchanged passing scope of the monitored suite; it is not a claim that the
original full command returned green. Native integration build tags are excluded
and native-test environment variables were absent.

After publication, CI workflow Check (`354268218`), run `46915892723`, attempt 1,
was observed `in_progress` at this exact head:
<https://github.com/aither64/codex-web/actions/runs/46915892723>.
Lead owns runtime CI observation and independent final review; no long native
integration has run. The worktree remains clean, and no commands or mutations
owned by implementer0 remain running or uncertain.

Next: lead acceptance/review, DW pin window and CI outcome. B/D may use the
published settled interface. C's trusted hidden-model DW adapter extension must
remain with B/D's provider helper owners; A supplies the CW primitive only and
has not edited DW. This boundary/API was clarified directly to C/B/D. Target
entitlement and provider-fork continuation admission remain later DW/rollout
checks, not this library package.
