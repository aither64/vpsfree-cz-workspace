# Gen-data adapter final committed-unit review

Worktree confctl-gendata-public; base5e3b34ab2ac52c11cdb3dd4e8d972005cd617ed5,
head411bb3131c27129c59e099219dbdcc253b432d80, clean/sole-parent one commit
gen-data: connect the vpsAdmin command adapter. Exactly two new files:
internal/core/gendata_cli.go56 lines and gendata_cli_test.go486 lines.
Existing reviewed provider/prompt/generator dependencies are already on MAIN.
No new library/framework, shared CLI/registry, pin update, migration or obsolete
iteration/repeated update stream in this unit. Full product review later.

Author handoff /tmp/2026-10-09-confctl-gendata-public-implementer2-v1/handoff.md
and commands/selected-tests.json/failures.md. API GenData(inv,stdin,stdout,stderr)
and LogGenDataCLI. Retains one local input reader, direct warning stderr,
auth before inventory, network skips inventory, All completes containers then
network with same client; no credential/prompt/token/body logging.
Check adapter ties actually reviewed dependencies, cancellation/input/partial
file semantics, exact machine-data output/auth request and log safety.
Shared GenDataHandler/availability/log/dispatch import is intentionally pending
imp3. No production API/credentials/network test, no availability claim.

Checks declaredGo1.26.5:21 selected core groups0/package0.574s,36 providergroups0/
package0.308s; core+gendata vet0,gofmt/whitespace0, ordinary hooks commit0.
Tests use net.Pipe with real TLS/HTTP after sandbox listener refusal; file/pipe
input and prompt code execute. Full CLI/installed/PTTY checks separate.
Human output may differ under approved reset; same CLI/actions/machine data/
known statuses remain. Old Bash/wholeenv provenance gates not relevant.
No prose change in unit; owning source comments document composition.

Apply mandatory-change-review skill ALL FOUR lanes High(authentication/data
writes/public CLI/cancellation). Reviewer0 health,1helpers,2tests are active;
reviewer3 is lowest eligible available retained member. Read applicable AGENTS/
lane refs/active delivery-reset-design.md. No edits/nested agents/long checks.
Return concrete ranked findings or NO FINDINGS plus residual gaps, explicit
complete unit history/repeated-stream/migration conclusions. Not full29 readiness.

